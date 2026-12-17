data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

data "aws_partition" "current" {}

data "aws_ssm_parameter" "slack_token" {
  name = "/codebuild/slack_oauth_token"
}

data "aws_ssm_parameters_by_path" "cdn_domain_list" {
  provider = aws.domain-cdn

  path      = "/platform/${var.application}/${var.environment}/cdn_domains_list"
  recursive = false
}

data "aws_vpc" "vpc" {
  filter {
    name   = "tag:Name"
    values = [var.vpc_name]
  }
}

data "aws_subnets" "public-subnets" {
  filter {
    name   = "tag:Name"
    values = ["${var.vpc_name}-public-*"]
  }
}

data "aws_subnets" "private-subnets" {
  filter {
    name   = "tag:Name"
    values = ["${var.vpc_name}-private-*"]
  }
}

data "aws_security_group" "vpc_base_sg" {
  name = "${data.aws_vpc.vpc.tags["Name"]}-base-sg"
}

resource "aws_lb" "this" {
  # checkov:skip=CKV2_AWS_20: Redirects for HTTP requests into HTTPS happens on the CDN
  # checkov:skip=CKV2_AWS_28: WAF is outside of platform-tools/terraform
  # checkov:skip=CKV2_AWS_76: Ticket to address https://uktrade.atlassian.net/browse/DBTP-2103
  name               = "${var.application}-${var.environment}"
  load_balancer_type = "application"
  subnets            = tolist(data.aws_subnets.public-subnets.ids)
  security_groups = [
    aws_security_group.alb-security-group["http"].id,
    aws_security_group.alb-security-group["https"].id
  ]
  access_logs {
    bucket  = var.environment == "prod" ? "alb-access-logs-prod-812359060647-eu-west-2-an" : "alb-access-logs-non-prod-812359060647-eu-west-2-an"
    prefix  = "${var.application}/${var.environment}"
    enabled = true
  }

  tags = local.tags

  drop_invalid_header_fields = true
  enable_deletion_protection = true
}

resource "aws_lb_listener" "alb-listener" {
  # checkov:skip=CKV_AWS_2:Checkov Looking for Hard Coded HTTPS but we use a variable.
  # checkov:skip=CKV2_AWS_74: Ticket to address https://uktrade.atlassian.net/browse/DBTP-2103
  # checkov:skip=CKV_AWS_103:Checkov Looking for Hard Coded TLS1.2 but we use a variable.
  depends_on = [aws_acm_certificate_validation.cert_validate]

  for_each          = local.protocols
  load_balancer_arn = aws_lb.this.arn
  port              = each.value.port
  protocol          = upper(each.key)
  ssl_policy        = each.value.ssl_policy
  certificate_arn   = each.value.certificate_arn
  tags              = local.tags
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.http-target-group.arn
  }
}

resource "aws_security_group" "alb-security-group" {
  # checkov:skip=CKV2_AWS_5: False Positive in Checkov - https://github.com/bridgecrewio/checkov/issues/3010
  # checkov:skip=CKV_AWS_260: Ingress traffic from 0.0.0.0:0 is necessary to enable connecting to web services
  for_each    = local.protocols
  name        = "${var.application}-${var.environment}-alb-${each.key}"
  description = "Managed by Terraform"
  vpc_id      = data.aws_vpc.vpc.id
  tags        = local.tags
  ingress {
    description = "Allow from anyone on port ${each.value.port}"
    from_port   = each.value.port
    to_port     = each.value.port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    description = "Allow traffic out on port ${each.value.port}"
    protocol    = "tcp"
    from_port   = 0
    to_port     = 65535
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_lb_target_group" "http-target-group" {
  # checkov:skip=CKV_AWS_261:Health Check is Defined by copilot
  # checkov:skip=CKV_AWS_378:HTTPS not used for default target group, Copilot created TGs used instead
  name        = "${var.application}-${var.environment}-http"
  port        = 80
  protocol    = "HTTP"
  target_type = "ip"
  vpc_id      = data.aws_vpc.vpc.id
  tags        = local.tags
}

# Certificate for the ALB primary domain and any additional domains that point directly to the ALB. CDN domains are no longer required in the SANs.
resource "aws_acm_certificate" "certificate" {
  domain_name               = local.domain_name
  subject_alternative_names = coalesce(try((keys(local.san_list)), null), [])
  validation_method         = "DNS"
  key_algorithm             = "RSA_2048"
  tags                      = local.tags

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_acm_certificate_validation" "cert_validate" {
  certificate_arn         = aws_acm_certificate.certificate.arn
  validation_record_fqdns = [for record in aws_route53_record.validation-record-san : record.fqdn]
}

## End of Application Load Balancer section.


## Start of section that updates AWS R53 records in either the Dev or Prod AWS account, dependant on the provider aws.domain.

# This makes sure the correct root domain is selected for each of the certificate fqdn.
data "aws_route53_zone" "domain-root" {
  provider = aws.domain

  count = local.number_of_domains
  name  = local.full_list[tolist(aws_acm_certificate.certificate.domain_validation_options)[count.index].domain_name]
}

resource "aws_route53_record" "validation-record-san" {
  provider = aws.domain

  count   = local.number_of_domains
  zone_id = data.aws_route53_zone.domain-root[count.index].zone_id
  name    = tolist(aws_acm_certificate.certificate.domain_validation_options)[count.index].resource_record_name
  type    = tolist(aws_acm_certificate.certificate.domain_validation_options)[count.index].resource_record_type
  records = [tolist(aws_acm_certificate.certificate.domain_validation_options)[count.index].resource_record_value]
  ttl     = 300
}

# Add ALB DNS name to application internal DNS record.
data "aws_route53_zone" "domain-alb" {
  provider = aws.domain

  name = "${var.application}.${local.domain_suffix}"
}

resource "aws_route53_record" "alb-record" {
  provider = aws.domain

  zone_id = data.aws_route53_zone.domain-alb.zone_id
  name    = local.domain_name
  type    = "CNAME"
  records = [aws_lb.this.dns_name]
  ttl     = 300
}

# This is only run if there are additional application domains (not to be confused with CDN domains).
# Add ALB DNS name to applications additional domain.
resource "aws_route53_record" "additional-address" {
  provider = aws.domain

  count   = var.config.additional_address_list == null ? 0 : length(var.config.additional_address_list)
  zone_id = data.aws_route53_zone.domain-alb.zone_id
  name    = "${var.config.additional_address_list[count.index]}.${local.additional_address_domain}"
  type    = "CNAME"
  records = [aws_lb.this.dns_name]
  ttl     = 300
}


output "cert-arn" {
  value = aws_acm_certificate.certificate.arn
}

output "alb-arn" {
  value = aws_lb.this.arn
}


## This section configures WAF on ALB to attach security token.

# Random password for the secret value
resource "random_password" "origin-secret" {
  length           = 32
  special          = false
  override_special = "_%@"
}

resource "aws_wafv2_web_acl" "waf-acl" {
  # checkov:skip=CKV2_AWS_31: Ensure WAF2 has a Logging Configuration to be done new ticket
  # checkov:skip=CKV_AWS_192: AWSManagedRulesKnownBadInputsRuleSet handles on the CDN
  for_each    = toset(local.cdn_enabled ? [""] : [])
  name        = "${var.application}-${var.environment}-ACL"
  description = "CloudFront Origin Verify"
  scope       = "REGIONAL"

  default_action {
    block {} # Action to perform if none of the rules contained in the WebACL match
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "${var.application}-${var.environment}-XOriginVerify"
    sampled_requests_enabled   = true
  }

  rule {
    name     = "${var.application}-${var.environment}-XOriginVerify"
    priority = "0"

    action {
      allow {}
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "${var.application}-${var.environment}-XMetric"
      sampled_requests_enabled   = true
    }

    # This is just a holding rule, it needs to initially not block any traffic.
    statement {
      not_statement {
        statement {
          byte_match_statement {
            field_to_match {
              single_header {
                name = "x-origin-verify"
              }
            }
            positional_constraint = "EXACTLY"
            search_string         = "initial"
            text_transformation {
              priority = 0
              type     = "NONE"
            }
          }
        }
      }
    }
  }

  lifecycle {
    # Use `ignore_changes` to allow rotation without Terraform overwriting the value
    ignore_changes = [rule]
  }
  tags = local.tags

}

# AWS Lambda for listener rule insertion

resource "aws_iam_role" "listener-rule-organiser-role" {
  count = local.non_copilot_service_deployment_mode

  name               = "${var.application}-${var.environment}-listener-rule-organiser-role"
  assume_role_policy = data.aws_iam_policy_document.listener-rule-organiser-role-assume[count.index].json
  tags               = local.tags
}

data "aws_iam_policy_document" "listener-rule-organiser-role-assume" {
  count = local.non_copilot_service_deployment_mode

  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
  }
}

data "aws_iam_policy_document" "listener-rule-organiser-role-policy" {
  count = local.non_copilot_service_deployment_mode

  statement {
    effect    = "Allow"
    actions   = ["elasticloadbalancing:CreateRule"]
    resources = [aws_lb_listener.alb-listener["https"].arn]
  }
  statement {
    effect = "Allow"
    actions = [
      "elasticloadbalancing:DescribeTags",
      "elasticloadbalancing:DescribeRules",
    ]
    resources = ["*"]
  }
  statement {
    effect = "Allow"
    actions = [
      "elasticloadbalancing:DeleteRule",
      "elasticloadbalancing:AddTags",
    ]
    resources = [
      "arn:${data.aws_partition.current.partition}:elasticloadbalancing:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:listener-rule/app/${local.alb_details.alb_name}/${local.alb_details.alb_id}/${local.alb_details.listener_id}/*"
    ]
  }
}

resource "aws_iam_role_policy" "listener-rule-organiser-role-policy" {
  count = local.non_copilot_service_deployment_mode

  role   = aws_iam_role.listener-rule-organiser-role[count.index].id
  name   = "ListenerRuleOragniser"
  policy = data.aws_iam_policy_document.listener-rule-organiser-role-policy[count.index].json
}

# This file needs to exist, but it's not directly used in the Terraform so...
# tflint-ignore: terraform_unused_declarations
# This resource creates the Lambda function code zip file
data "archive_file" "listener-rule-organiser-code" {
  count = local.non_copilot_service_deployment_mode

  type        = "zip"
  source_dir  = "${path.module}/lambda_function/listener_rule_organiser"
  output_path = "${path.module}/listener_rule_organiser.zip" # This zip contains only your function code
  excludes = [
    "**/.DS_Store",
    "**/.idea/*"
  ]
}

resource "aws_lambda_function" "listener-rule-organiser-function" {
  # Precedence in the Postgres Lambda to skip first 2 checks
  # checkov:skip=CKV_AWS_272:Code signing is not currently in use
  # checkov:skip=CKV_AWS_116:Dead letter queue not required due to the nature of this function
  # checkov:skip=CKV_AWS_173:Encryption of environmental variables is not configured with KMS key
  # checkov:skip=CKV_AWS_117:Run Lambda inside VPC with security groups & private subnets not necessary
  # checkov:skip=CKV_AWS_50:XRAY tracing not used
  count = local.non_copilot_service_deployment_mode

  depends_on       = [data.archive_file.listener-rule-organiser-code, aws_iam_role.listener-rule-organiser-role]
  filename         = data.archive_file.listener-rule-organiser-code[count.index].output_path
  function_name    = "${var.application}-${var.environment}-listener-rule-organiser"
  description      = "Listener Rule Organiser Lambda Function"
  handler          = "handler.handler"
  runtime          = "python3.13"
  timeout          = 300
  role             = aws_iam_role.listener-rule-organiser-role[count.index].arn
  source_code_hash = data.archive_file.listener-rule-organiser-code[count.index].output_base64sha256

  # To avoid race conditions, we only call one at a time
  reserved_concurrent_executions = 1

  environment {
    variables = {
      APPLICATION  = var.application
      ENVIRONMENT  = var.environment
      LISTENER_ARN = try(aws_lb_listener.alb-listener["https"].arn, "")
    }
  }

  tags = local.tags
}

# AWS Lambda for Secret Rotation Resources

# IAM Role for Lambda Execution
resource "aws_iam_role" "origin-secret-rotate-execution-role" {
  for_each = toset(local.cdn_enabled ? [""] : [])
  name     = "${var.application}-${var.environment}-origin-secret-rotate-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "lambda.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })

  tags = local.tags
}

data "aws_iam_policy_document" "origin_verify_rotate_policy" {

  for_each = toset(local.cdn_enabled ? [""] : [])
  statement {
    effect = "Allow"
    actions = [
      "logs:CreateLogGroup",
      "logs:CreateLogStream",
      "logs:PutLogEvents",
      "logs:DescribeLogStreams"
    ]
    resources = [
      "arn:aws:logs:eu-west-2:${data.aws_caller_identity.current.account_id}:log-group:/aws/lambda/*origin-secret-rotate*"
    ]
  }

  statement {
    effect = "Allow"
    actions = [
      "secretsmanager:DescribeSecret",
      "secretsmanager:GetSecretValue",
      "secretsmanager:PutSecretValue",
      "secretsmanager:UpdateSecretVersionStage"
    ]
    resources = [
      "arn:aws:secretsmanager:eu-west-2:${data.aws_caller_identity.current.account_id}:secret:${var.application}-${var.environment}-origin-verify-header-secret-*"
    ]
    condition {
      test     = "ArnEquals"
      variable = "aws:PrincipalArn"
      values = [
        aws_iam_role.origin-secret-rotate-execution-role[""].arn
      ]
    }
  }

  statement {
    effect    = "Allow"
    actions   = ["secretsmanager:GetRandomPassword"]
    resources = ["*"]
  }

  statement {
    effect = "Allow"
    actions = [
      "cloudfront:GetDistribution",
      "cloudfront:GetDistributionConfig",
      "cloudfront:ListDistributions",
      "cloudfront:UpdateDistribution"
    ]
    resources = [
      "arn:aws:cloudfront::${var.dns_account_id}:distribution/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = ["wafv2:*"]
    resources = [
      aws_wafv2_web_acl.waf-acl[""].arn
    ]
  }

  statement {
    effect  = "Allow"
    actions = ["wafv2:UpdateWebACL"]
    resources = [
      "arn:aws:wafv2:eu-west-2:${data.aws_caller_identity.current.account_id}:regional/managedruleset/*/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]
    resources = [
      "arn:aws:iam::${var.dns_account_id}:role/${var.application}-${var.environment}-secret-rotation-role"
    ]
  }

  statement {
    effect = "Allow"
    actions = [
      "kms:Decrypt",
      "kms:DescribeKey",
      "kms:Encrypt",
      "kms:GenerateDataKey"
    ]
    resources = [
      aws_kms_key.origin_verify_secret_key[""].arn
    ]
  }

  statement {
    sid    = "AllowVPCOperations"
    effect = "Allow"
    actions = [
      "ec2:AttachNetworkInterface",
      "ec2:CreateNetworkInterface",
      "ec2:DeleteNetworkInterface",
    ]

    resources = [
      "arn:aws:ec2:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:*",
    ]
    condition {
      test     = "ArnEquals"
      variable = "aws:PrincipalArn"
      values = [
        aws_iam_role.origin-secret-rotate-execution-role[""].arn
      ]
    }
  }

  statement {
    sid    = "AllowDescribeVPCOperations"
    effect = "Allow"
    actions = [
      "ec2:DescribeSubnets",
      "ec2:DescribeVpcs",
      "ec2:DescribeInstances",
      "ec2:DescribeDhcpOptions",
      "ec2:DescribeSecurityGroups",
      "ec2:DescribeNetworkInterfaces",
    ]

    # Describe & List actions will often require non-resource level permissions so must use a '*'
    resources = [
      "*",
    ]
    condition {
      test     = "ArnEquals"
      variable = "aws:PrincipalArn"
      values = [
        aws_iam_role.origin-secret-rotate-execution-role[""].arn
      ]
    }
  }
}


resource "aws_iam_role_policy" "origin_secret_rotate_policy" {
  for_each = toset(local.cdn_enabled ? [""] : [])
  name     = "OriginVerifyRotatePolicy"
  role     = aws_iam_role.origin-secret-rotate-execution-role[""].name
  policy   = data.aws_iam_policy_document.origin_verify_rotate_policy[""].json
}

# This file needs to exist, but it's not directly used in the Terraform so...
# tflint-ignore: terraform_unused_declarations
# This resource creates the Lambda function code zip file
data "archive_file" "origin-secret-rotate-code" {
  type        = "zip"
  source_dir  = "${path.module}/lambda_function/rotate_secret"
  output_path = "${path.module}/rotate_secret.zip" # This zip contains only your function code
  excludes = [
    "**/.DS_Store",
    "**/.idea/*"
  ]

  depends_on = [
    aws_iam_role.origin-secret-rotate-execution-role
  ]
}

# Secrets Manager Rotation Lambda Function
resource "aws_lambda_function" "origin-secret-rotate-function" {
  # Precedence in the Postgres Lambda to skip first 2 checks
  # checkov:skip=CKV_AWS_272:Code signing is not currently in use
  # checkov:skip=CKV_AWS_116:Dead letter queue not required due to the nature of this function
  # checkov:skip=CKV_AWS_173:Encryption of environmental variables is not configured with KMS key
  # checkov:skip=CKV_AWS_117:Run Lambda inside VPC with security groups & private subnets not necessary
  # checkov:skip=CKV_AWS_50:XRAY tracing not used
  for_each      = toset(local.cdn_enabled ? [""] : [])
  depends_on    = [data.archive_file.origin-secret-rotate-code, aws_iam_role.origin-secret-rotate-execution-role]
  filename      = data.archive_file.origin-secret-rotate-code.output_path
  function_name = "${var.application}-${var.environment}-origin-secret-rotate"
  description   = "Secrets Manager Rotation Lambda Function"
  handler       = "rotate_secret_lambda.lambda_handler"
  runtime       = "python3.13"
  timeout       = 300
  role          = aws_iam_role.origin-secret-rotate-execution-role[""].arn
  # this is not a user-facing function that needs to scale rapidly
  reserved_concurrent_executions = 5

  environment {
    variables = {
      SECRETID = aws_secretsmanager_secret.origin-verify-secret[""].arn
      WAFACLID = aws_wafv2_web_acl.waf-acl[""].id
      # todo: why are we splitting on |, should it just be aws_wafv2_web_acl.waf-acl.name?
      WAFACLNAME         = split("|", aws_wafv2_web_acl.waf-acl[""].name)[0]
      WAFRULEPRI         = "0"
      DISTROIDLIST       = local.domain_list
      HEADERNAME         = "x-origin-verify"
      APPLICATION        = var.application
      ENVIRONMENT        = var.environment
      ROLEARN            = "arn:aws:iam::${var.dns_account_id}:role/${var.application}-${var.environment}-secret-rotation-role"
      AWS_ACCOUNT        = data.aws_caller_identity.current.account_id
      SLACK_TOKEN        = data.aws_ssm_parameter.slack_token.value
      SLACK_CHANNEL      = local.config_with_defaults.slack_alert_channel_alb_secret_rotation
      WAF_SLEEP_DURATION = "75"
    }
  }

  # cross account access does not allow the ListLayers action to be called to retrieve layer version dynamically, so hardcoding
  layers           = [local.lambda_layer]
  source_code_hash = data.archive_file.origin-secret-rotate-code.output_base64sha256

  vpc_config {
    security_group_ids = [aws_security_group.alb-security-group["http"].id, data.aws_security_group.vpc_base_sg.id]
    subnet_ids         = tolist(data.aws_subnets.private-subnets.ids)
  }

  tags = local.tags
}

# Lambda Permission for Secrets Manager Rotation
resource "aws_lambda_permission" "rotate-function-invoke-permission" {
  for_each      = toset(local.cdn_enabled ? [""] : [])
  statement_id  = "AllowSecretsManagerInvocation"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.origin-secret-rotate-function[""].function_name
  principal     = "secretsmanager.amazonaws.com"

  # chekov CKV_AWS_364 requirement: limit lambda invocation by secrets in the same AWS account
  source_account = data.aws_caller_identity.current.account_id
}

# Associate WAF ACL with ALB
resource "aws_wafv2_web_acl_association" "waf-alb-association" {
  for_each     = toset(local.cdn_enabled ? [""] : [])
  resource_arn = aws_lb.this.arn
  web_acl_arn  = aws_wafv2_web_acl.waf-acl[""].arn
}

# Create role to allow platform-public-ingress to read origin verify secret
resource "aws_iam_role" "read_origin_verify_secret" {
  for_each           = toset(local.cdn_enabled ? [""] : [])
  name               = "${var.application}-${var.environment}-read-origin-verify-secret"
  assume_role_policy = data.aws_iam_policy_document.assume_read_secret[""].json
  tags               = local.tags
}

data "aws_iam_policy_document" "assume_read_secret" {
  for_each = toset(local.cdn_enabled ? [""] : [])
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]
    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${var.dns_account_id}:root"]
    }
    condition {
      test = "ArnLike"
      values = [
        "arn:aws:iam::${var.dns_account_id}:role/github-oidc-platform-public-ingress-*-role"
      ]
      variable = "aws:PrincipalArn"
    }
  }
}

resource "aws_iam_role_policy" "read_origin_verify_secret" {
  for_each = toset(local.cdn_enabled ? [""] : [])
  name     = "read-origin-verify-secret"
  role     = aws_iam_role.read_origin_verify_secret[""].id
  policy   = data.aws_iam_policy_document.read_origin_verify_secret_permissions[""].json
}

data "aws_iam_policy_document" "read_origin_verify_secret_permissions" {
  for_each = toset(local.cdn_enabled ? [""] : [])
  statement {
    effect = "Allow"
    actions = [
      "secretsmanager:DescribeSecret",
      "secretsmanager:GetSecretValue",
      "secretsmanager:GetResourcePolicy"
    ]
    resources = [
      "arn:aws:secretsmanager:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:secret:${var.application}-${var.environment}-origin-verify-header-secret-*"
    ]
  }
  statement {
    effect = "Allow"
    actions = [
      "kms:Decrypt"
    ]
    resources = [
      aws_kms_key.origin_verify_secret_key[""].arn
    ]
  }
}

# These moved blocks are to prevent resources being recreated
moved {
  from = data.archive_file.lambda
  to   = data.archive_file.origin-secret-rotate-code
}

moved {
  from = aws_wafv2_web_acl.waf-acl
  to   = aws_wafv2_web_acl.waf-acl[""]
}

moved {
  from = aws_wafv2_web_acl_association.waf-alb-association
  to   = aws_wafv2_web_acl_association.waf-alb-association[""]
}

moved {
  from = aws_lambda_function.origin-secret-rotate-function
  to   = aws_lambda_function.origin-secret-rotate-function[""]
}

moved {
  from = aws_iam_role.origin-secret-rotate-execution-role
  to   = aws_iam_role.origin-secret-rotate-execution-role[""]
}

moved {
  from = aws_lambda_permission.rotate-function-invoke-permission
  to   = aws_lambda_permission.rotate-function-invoke-permission[""]
}

moved {
  from = aws_iam_role_policy.origin_secret_rotate_policy
  to   = aws_iam_role_policy.origin_secret_rotate_policy[""]
}
