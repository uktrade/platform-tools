data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

data "aws_iam_policy_document" "assume_codepipeline_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["codepipeline.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]

    condition {
      test     = "StringEquals"
      variable = "aws:SourceArn"
      values = [
        "arn:aws:codepipeline:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:${var.application}-${var.pipeline_name}-environment-pipeline"
      ]
    }
  }
}

data "aws_iam_policy_document" "access_artifact_store" {
  # checkov:skip=CKV_AWS_111:Permissions required to change ACLs on uploaded artifacts
  # checkov:skip=CKV_AWS_356:Permissions required to upload artifacts
  statement {
    effect = "Allow"

    actions = [
      "s3:GetObject",
      "s3:GetObjectVersion",
      "s3:GetBucketVersioning",
      "s3:PutObjectAcl",
      "s3:PutObject",
    ]

    resources = [
      aws_s3_bucket.artifact_store.arn,
      "${aws_s3_bucket.artifact_store.arn}/*"
    ]
  }

  # All three of these slightly differently named permissions exist in AWS and we need these.
  statement {
    effect = "Allow"
    actions = [
      "codestarconnections:UseConnection",  # API perm
      "codestar-connections:UseConnection", # Old name for old connections
      "codeconnections:UseConnection",      # New name for new connections
      "codeconnections:ListTagsForResource"
    ]
    resources = [data.external.codestar_connections.result["ConnectionArn"]]
  }

  statement {
    effect = "Allow"
    actions = [
      "codestar-connections:ListConnections",     # Old name for old connections
      "codeconnections:ListConnections",          # New name for new connections
      "codestar-connections:ListTagsForResource", # Old name for old connections
      "codeconnections:ListTagsForResource",      # New name for new connections
      "codestar-connections:PassConnection",      # New name for new connections
      "codeconnections:PassConnection"            # Old name for old connections
    ]
    resources = [
      "arn:aws:codestar-connections:eu-west-2:${data.aws_caller_identity.current.account_id}:*",
      "arn:aws:codeconnections:eu-west-2:${data.aws_caller_identity.current.account_id}:*"
    ]
  }

  statement {
    effect = "Allow"

    actions = [
      "codebuild:BatchGetBuilds",
      "codebuild:StartBuild",
    ]

    resources = ["*"]
  }

  statement {
    effect = "Allow"
    actions = [
      "kms:GenerateDataKey",
      "kms:Decrypt"
    ]
    resources = [
      aws_kms_key.artifact_store_kms_key.arn
    ]
  }
}

data "aws_iam_policy_document" "assume_codebuild_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["codebuild.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]

    condition {
      test     = "StringEquals"
      variable = "aws:SourceArn"
      values = compact([
        "arn:aws:codebuild:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:project/${var.application}-${var.pipeline_name}-environment-pipeline-plan",
        "arn:aws:codebuild:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:project/${var.application}-${var.pipeline_name}-environment-pipeline-build",
        "arn:aws:codebuild:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:project/${var.application}-${var.pipeline_name}-environment-pipeline-apply",
        local.triggers_another_pipeline ? "arn:aws:codebuild:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:project/${var.application}-${var.pipeline_name}-environment-pipeline-trigger" : null
      ])
    }
  }

  statement {
    effect = "Allow"

    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"]
    }

    actions = ["sts:AssumeRole"]

    condition {
      test     = "StringLike"
      variable = "sts:RoleSessionName"

      values = [
        "environment-pipeline-platform-helper-generate-*"
      ]
    }
  }

  dynamic "statement" {
    for_each = toset(local.triggers_another_pipeline ? [""] : [])
    content {
      effect = "Allow"

      principals {
        type        = "AWS"
        identifiers = [local.triggered_pipeline_codebuild_role]
      }

      actions = ["sts:AssumeRole"]
    }
  }
}

data "aws_iam_policy_document" "write_environment_pipeline_codebuild_logs" {
  statement {
    sid    = "CloudWatchLogs"
    effect = "Allow"
    actions = [
      "logs:CreateLogGroup",
      "logs:CreateLogStream",
      "logs:PutLogEvents",
      "logs:TagLogGroup"
    ]
    resources = [
      aws_cloudwatch_log_group.environment_pipeline_codebuild.arn,
      "${aws_cloudwatch_log_group.environment_pipeline_codebuild.arn}:*",
      "arn:aws:logs:${local.account_region}:log-group:*"
    ]
  }
}

data "aws_s3_bucket" "state_bucket" {
  bucket = "terraform-platform-state-${local.stages[0].accounts.deploy.name}"
}

data "aws_iam_policy_document" "state_bucket_access" {
  statement {
    actions = [
      "s3:ListBucket",
      "s3:GetObject",
      "s3:PutObject"
    ]
    resources = [
      data.aws_s3_bucket.state_bucket.arn,
      "${data.aws_s3_bucket.state_bucket.arn}/*"
    ]
  }
}

data "aws_kms_key" "state_kms_key" {
  key_id = "alias/terraform-platform-state-s3-key-${local.stages[0].accounts.deploy.name}"
}

data "aws_iam_policy_document" "state_kms_key_access" {
  statement {
    actions = [
      "kms:ListKeys",
      "kms:Decrypt",
      "kms:GenerateDataKey"
    ]
    resources = [
      data.aws_kms_key.state_kms_key.arn
    ]
  }
}

data "aws_iam_policy_document" "state_dynamo_db_access" {
  statement {
    actions = [
      "dynamodb:DescribeTable",
      "dynamodb:GetItem",
      "dynamodb:PutItem",
      "dynamodb:DeleteItem"
    ]
    resources = [
      "arn:aws:dynamodb:${local.account_region}:table/terraform-platform-lockdb-${local.stages[0].accounts.deploy.name}"
    ]
  }
}

data "aws_iam_policy_document" "ec2_read_access" {
  statement {
    actions = [
      "ec2:DescribeVpcs",
      "ec2:DescribeSubnets",
      "ec2:DescribeSecurityGroups",
      "ec2:DescribeSecurityGroupRules",
      "ec2:DescribeNetworkInterfaces",
      "ec2:DescribePrefixLists",
      "ec2:DescribeVpcEndpoints",
      "ec2:DescribeAccountAttributes",
      "ec2:DescribeInternetGateways"
    ]
    resources = [
      "*"
    ]
  }

  statement {
    actions = [
      "ec2:DescribeVpcAttribute",
      "ec2:CreateSecurityGroup"
    ]
    resources = [
      "arn:aws:ec2:${local.account_region}:vpc/*"
    ]
  }
}

data "aws_ssm_parameter" "central_log_group_parameter" {
  name = "/copilot/tools/central_log_groups"
}

data "aws_iam_policy_document" "ssm_read_access" {
  statement {
    actions = [
      "ssm:GetParameter",
      "ssm:GetParameters"
    ]
    resources = [
      data.aws_ssm_parameter.central_log_group_parameter.arn,
      "arn:aws:ssm:${local.account_region}:parameter/codebuild/slack_*"
    ]
  }
}

data "aws_iam_policy_document" "dns_account_assume_role" {
  statement {
    actions = [
      "sts:AssumeRole"
    ]
    resources = local.dns_account_assumed_roles
  }
}

data "aws_iam_policy_document" "load_balancer" {
  statement {
    actions = [
      "elasticloadbalancing:DescribeTargetGroups",
      "elasticloadbalancing:DescribeTargetGroupAttributes",
      "elasticloadbalancing:DescribeTags",
      "elasticloadbalancing:DescribeLoadBalancers",
      "elasticloadbalancing:DescribeLoadBalancerAttributes",
      "elasticloadbalancing:DescribeSSLPolicies",
      "elasticloadbalancing:DescribeListeners",
      "elasticloadbalancing:DescribeTargetHealth",
      "elasticloadbalancing:DescribeRules",
      "elasticloadbalancing:DescribeListenerCertificates",
      "elasticloadbalancing:DescribeListenerAttributes"
    ]
    resources = [
      "*"
    ]
  }

  statement {
    actions = [
      "elasticloadbalancing:CreateTargetGroup",
      "elasticloadbalancing:AddTags",
      "elasticloadbalancing:ModifyTargetGroupAttributes",
      "elasticloadbalancing:DeleteTargetGroup"
    ]
    resources = [for env in local.environment_config :
      "arn:aws:elasticloadbalancing:${local.account_region}:targetgroup/${var.application}-${env.name}-http/*"
    ]
  }


  statement {
    actions = [
      "elasticloadbalancing:CreateLoadBalancer",
      "elasticloadbalancing:AddTags",
      "elasticloadbalancing:ModifyLoadBalancerAttributes",
      "elasticloadbalancing:CreateListener",
      "elasticloadbalancing:ModifyListener",
      "elasticloadbalancing:SetWebACL"
    ]
    resources = [for env in local.environment_config :
      "arn:aws:elasticloadbalancing:${local.account_region}:loadbalancer/app/${var.application}-${env.name}/*"
    ]
  }


  statement {
    actions = [
      "elasticloadbalancing:AddTags",
      "elasticloadbalancing:ModifyListener",
      "elasticloadbalancing:CreateRule"
    ]
    resources = flatten([for env in local.environment_config : [
      "arn:aws:elasticloadbalancing:${local.account_region}:listener/app/${var.application}-${env.name}/*",
      "arn:aws:elasticloadbalancing:${local.account_region}:listener-rule/app/${var.application}-${env.name}/*"
      ]
    ])
  }

  statement {
    actions = [
      "cloudfront:ListCachePolicies",
      "cloudfront:GetCachePolicy"
    ]
    resources = [
      "arn:aws:cloudfront::${data.aws_caller_identity.current.account_id}:cache-policy/*"
    ]
  }

  statement {
    sid    = "AllowCreateElasticLoadBalancingServiceLinkedRole"
    effect = "Allow"

    actions = [
      "iam:CreateServiceLinkedRole" # Required during ALB creation
    ]

    resources = [
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/aws-service-role/elasticloadbalancing.amazonaws.com/AWSServiceRoleForElasticLoadBalancing"
    ]

    condition {
      test     = "StringLike"
      values   = ["elasticloadbalancing.amazonaws.com"]
      variable = "iam:AWSServiceName"
    }
  }
}

resource "aws_iam_policy" "load_balancer" {
  name        = "${var.application}-${var.pipeline_name}-pipeline-load-balancer-access"
  path        = "/${var.application}/codebuild/"
  description = "Allow ${var.application} codebuild job to access load-balancer resources"
  policy      = data.aws_iam_policy_document.load_balancer.json
}

data "aws_iam_policy_document" "certificate" {
  statement {
    actions = [
      "acm:RequestCertificate",
      "acm:AddTagsToCertificate",
      "acm:DeleteCertificate",
      "acm:DescribeCertificate",
      "acm:ListTagsForCertificate",
    ]
    resources = [
      "arn:aws:acm:${local.account_region}:certificate/*"
    ]
  }

  statement {
    actions = [
      "acm:ListCertificates",
    ]
    resources = [
      "*"
    ]
  }

  statement {
    actions = [
      "acm:GetCertificate"
    ]
    resources = [
      "arn:aws:acm:${local.account_region}:certificate/*"
    ]
  }
}

data "aws_iam_policy_document" "security_group" {
  statement {
    actions = [
      "ec2:CreateSecurityGroup",
      "ec2:CreateTags",
      "ec2:RevokeSecurityGroupEgress",
      "ec2:RevokeSecurityGroupIngress",
      "ec2:DeleteSecurityGroup",
      "ec2:AuthorizeSecurityGroupIngress",
      "ec2:AuthorizeSecurityGroupEgress"
    ]
    resources = [
      "arn:aws:ec2:${local.account_region}:security-group/*"
    ]
  }
}

data "aws_iam_policy_document" "vpc_endpoints" {
  statement {
    actions = [
      "ec2:CreateTags",
      "ec2:DeleteVpcEndpoints",
    ]
    resources = [
      "arn:aws:ec2:${local.account_region}:vpc-endpoint/*"
    ]
  }
  statement {
    actions = [
      "ec2:CreateVpcEndpoint",
    ]
    resources = [
      "arn:aws:ec2:${local.account_region}:security-group/*",
      "arn:aws:ec2:${local.account_region}:subnet/*",
      "arn:aws:ec2:${local.account_region}:vpc/*",
      "arn:aws:ec2:${local.account_region}:vpc-endpoint/*",
    ]
  }
}

data "aws_iam_policy_document" "ssm_parameter" {
  statement {
    actions = [
      "ssm:DescribeParameters"
    ]
    resources = [
      "arn:aws:ssm:${local.account_region}:*"
    ]
  }

  statement {
    actions = [
      "ssm:PutParameter",
      "ssm:GetParameter",
      "ssm:GetParameters",
      "ssm:GetParametersByPath",
      "ssm:DeleteParameter",
      "ssm:AddTagsToResource",
      "ssm:ListTagsForResource"
    ]
    resources = [
      "arn:aws:ssm:${local.account_region}:parameter/copilot/${var.application}/*/secrets/*",
      "arn:aws:ssm:${local.account_region}:parameter/copilot/applications/${var.application}",
      "arn:aws:ssm:${local.account_region}:parameter/copilot/applications/${var.application}/*",
      "arn:aws:ssm:${local.account_region}:parameter/***"
    ]
  }
}

data "aws_ssm_parameter" "log-destination-arn" {
  name = "/copilot/tools/central_log_groups"
}

data "aws_iam_policy_document" "kms_key" {
  statement {
    actions = [
      "kms:CreateKey",
      "kms:ListAliases"
    ]
    resources = [
      "*"
    ]
  }

  statement {
    actions = [
      "kms:*"
    ]
    resources = [
      "arn:aws:kms:${local.account_region}:key/*"
    ]
  }

  statement {
    actions = [
      "kms:CreateAlias",
      "kms:DeleteAlias"
    ]
    resources = [
      "arn:aws:kms:${local.account_region}:alias/${var.application}-*"
    ]
  }
}

data "aws_iam_policy_document" "postgres" {
  statement {
    actions = [
      "iam:PassRole"
    ]
    resources = [
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.application}-adminrole",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/*-copy-pipeline-*"
    ]
  }

  statement {
    actions = [
      "iam:CreateRole",
      "iam:GetRole",
      "iam:ListRolePolicies",
      "iam:ListAttachedRolePolicies",
      "iam:ListInstanceProfilesForRole",
      "iam:DeleteRole",
      "iam:AttachRolePolicy",
      "iam:PutRolePolicy",
      "iam:GetRolePolicy",
      "iam:DeleteRolePolicy",
      "iam:PassRole",
      "iam:UpdateAssumeRolePolicy",
      "iam:DetachRolePolicy"
    ]

    resources = flatten([for env in local.environment_config : [
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/*${var.application}-${env.name}-*",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/rds-enhanced-monitoring-*"
      ]
    ])
  }


  statement {
    actions = [
      "lambda:GetFunction",
      "lambda:InvokeFunction",
      "lambda:ListVersionsByFunction",
      "lambda:GetFunctionCodeSigningConfig",
      "lambda:UpdateFunctionCode",
      "lambda:UpdateFunctionConfiguration",
      "lambda:CreateFunction",
      "lambda:DeleteFunction",
      "lambda:TagResource",
      "lambda:PutFunctionConcurrency"
    ]
    resources = flatten([for env in local.environment_config : [
      "arn:aws:lambda:${local.account_region}:function:${var.application}-${env.name}-*",
    ]])
  }

  statement {
    actions = [
      "lambda:GetLayerVersion"
    ]
    resources = [
      "arn:aws:lambda:eu-west-2:763451185160:layer:python-postgres:*",
      "arn:aws:lambda:eu-west-2:763451185160:layer:python-requests:*"
    ]
  }

  statement {
    actions = [
      "rds:CreateDBParameterGroup",
      "rds:AddTagsToResource",
      "rds:ModifyDBParameterGroup",
      "rds:DescribeDBParameterGroups",
      "rds:DescribeDBParameters",
      "rds:ListTagsForResource",
      "rds:CreateDBInstance",
      "rds:ModifyDBInstance",
      "rds:DeleteDBParameterGroup"
    ]
    resources = [for env in local.environment_config :
      "arn:aws:rds:${local.account_region}:pg:${var.application}-${env.name}-*"
    ]
  }

  statement {
    actions = [
      "rds:CreateDBSubnetGroup",
      "rds:AddTagsToResource",
      "rds:DescribeDBSubnetGroups",
      "rds:ListTagsForResource",
      "rds:DeleteDBSubnetGroup",
      "rds:CreateDBInstance"
    ]
    resources = [for env in local.environment_config :
      "arn:aws:rds:${local.account_region}:subgrp:${var.application}-${env.name}-*"
    ]
  }


  statement {
    actions = [
      "rds:DescribeDBInstances"
    ]
    resources = [
      "arn:aws:rds:${local.account_region}:db:*"
    ]
  }

  statement {
    actions = [
      "rds:CreateDBInstance",
      "rds:AddTagsToResource",
      "rds:ModifyDBInstance"
    ]
    resources = [for env in local.environment_config :
      "arn:aws:rds:${local.account_region}:db:${var.application}-${env.name}-*"
    ]
  }

  statement {
    actions = [
      "secretsmanager:*",
      "kms:*"
    ]
    resources = [
      "arn:aws:secretsmanager:${local.account_region}:secret:rds*"
    ]
  }

  statement {
    sid    = "AllowCreateRDSServiceLinkedRole"
    effect = "Allow"

    actions = [
      "iam:CreateServiceLinkedRole" # Required during RDS DB instance creation
    ]

    resources = [
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/aws-service-role/rds.amazonaws.com/AWSServiceRoleForRDS"
    ]

    condition {
      test     = "StringLike"
      values   = ["rds.amazonaws.com"]
      variable = "iam:AWSServiceName"
    }
  }

  statement {
    sid    = "AllowCreateElastiCacheServiceLinkedRole"
    effect = "Allow"

    actions = [
      "iam:CreateServiceLinkedRole" # Required during ElastiCache Subnet Group creation
    ]

    resources = [
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/aws-service-role/elasticache.amazonaws.com/AWSServiceRoleForElastiCache*"
    ]

    condition {
      test     = "StringLike"
      values   = ["elasticache.amazonaws.com"]
      variable = "iam:AWSServiceName"
    }
  }
}

resource "aws_iam_policy" "postgres" {
  name        = "${var.application}-${var.pipeline_name}-pipeline-postgres-access"
  path        = "/${var.application}/codebuild/"
  description = "Allow ${var.application} codebuild job to access postgres resources"
  policy      = data.aws_iam_policy_document.postgres.json
}

data "aws_iam_policy_document" "ecs" {
  # New ECS cluster perms here:
  statement {
    sid = "AllowECSClusterCreate"
    actions = [
      "ecs:CreateCluster",
      "ecs:TagResource",
      "ecs:DescribeClusters",
      "ecs:DeleteCluster",
      "ecs:PutClusterCapacityProviders",
      "ecs:UntagResource",
      "ecs:ListTagsForResource"
    ]
    resources = [
      for env in local.environment_config :
      "arn:aws:ecs:${local.account_region}:cluster/${var.application}-${env.name}-cluster"
    ]
  }

  statement {
    sid = "AllowCreateServiceDiscoveryNamespace"
    actions = [
      "servicediscovery:GetNamespace",
      "servicediscovery:GetOperation",
      "servicediscovery:TagResource",
      "servicediscovery:ListTagsForResource",
      "servicediscovery:CreatePrivateDnsNamespace",
      "servicediscovery:DeleteNamespace"
    ]
    resources = [
      "arn:aws:servicediscovery:${local.account_region}:*"
    ]
  }

  statement {
    sid = "CreateDnsForServiceDiscovery"
    actions = [
      "route53:CreateHostedZone"
    ]
    resources = [
      "*"
    ]
  }

  # Old Copilot ECS cluster perms below:
  statement {
    sid = "AllowTaskDefinitionsRead"
    actions = [
      "ecs:ListTaskDefinitionFamilies",
      "ecs:ListTaskDefinitions",
      "ecs:DescribeTaskDefinition",
    ]
    resources = ["*"]
  }

  statement {
    sid = "AllowRegister"
    actions = [
      "ecs:RegisterTaskDefinition",
    ]
    resources = [
      "arn:aws:ecs:${local.account_region}:task-definition/*",
      "arn:aws:ecs:${local.account_region}:task-definition/"
    ]
  }

  statement {
    sid = "AllowDeregister"
    actions = [
      "ecs:DeregisterTaskDefinition"
    ]
    resources = [
      "*"
    ]
  }

  statement {
    sid    = "AllowCreateECSServiceLinkedRole"
    effect = "Allow"

    actions = [
      "iam:CreateServiceLinkedRole" # Required for provisionning 'aws_ecs_cluster_capacity_providers' and other ECS resources
    ]

    resources = [
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/aws-service-role/ecs.amazonaws.com/AWSServiceRoleForECS"
    ]

    condition {
      test     = "StringLike"
      values   = ["ecs.amazonaws.com"]
      variable = "iam:AWSServiceName"
    }
  }
}

resource "aws_iam_policy" "ecs" {
  name        = "${var.application}-${var.pipeline_name}-pipeline-ecs-access"
  path        = "/${var.application}/codebuild/"
  description = "Allow ${var.application} codebuild job to access ecs resources"
  policy      = data.aws_iam_policy_document.ecs.json
}

data "aws_iam_policy_document" "origin_secret_rotate_access" {
  statement {
    effect = "Allow"
    actions = [
      "lambda:GetPolicy",
      "lambda:RemovePermission",
      "lambda:DeleteFunction",
      "lambda:TagResource",
      "lambda:PutFunctionConcurrency",
      "lambda:AddPermission",
      "lambda:DeleteFunction"
    ]
    resources = [
      for env in local.environment_config : "arn:aws:lambda:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:function:${var.application}-${env.name}-origin-secret-rotate"
    ]
  }

  statement {
    sid    = "LambdaLayerAccess"
    effect = "Allow"
    actions = [
      "lambda:GetLayerVersion"
    ]
    resources = [
      local.lambda_layer
    ]
  }

  statement {
    sid    = "WAFv2ReadAccess"
    effect = "Allow"
    actions = [
      "wafv2:GetWebACL",
      "wafv2:GetWebACLForResource",
      "wafv2:ListTagsForResource",
      "wafv2:DeleteWebACL",
      "wafv2:CreateWebACL",
      "wafv2:TagResource",
      "wafv2:AssociateWebACL"
    ]
    resources = [
      "arn:aws:wafv2:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:regional/webacl/*/*"
    ]
  }

  statement {
    sid    = "WAFv2RuleSetAccess"
    effect = "Allow"
    actions = [
      "wafv2:CreateWebACL"
    ]
    resources = [
      "arn:aws:wafv2:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:regional/managedruleset/*/*"
    ]
  }

  statement {
    effect = "Allow"
    actions = [
      "secretsmanager:DescribeSecret",
      "secretsmanager:GetSecretValue",
      "secretsmanager:GetResourcePolicy",
      "secretsmanager:DeleteResourcePolicy",
      "secretsmanager:CancelRotateSecret",
      "secretsmanager:DeleteSecret",
      "secretsmanager:CreateSecret",
      "secretsmanager:TagResource",
      "secretsmanager:PutResourcePolicy",
      "secretsmanager:PutSecretValue",
      "secretsmanager:RotateSecret"
    ]
    resources = [
      for env in local.environment_config : "arn:aws:secretsmanager:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:secret:${var.application}-${env.name}-origin-verify-header-secret-*"
    ]
  }

  statement {
    effect = "Allow"
    actions = [
      "iam:TagRole"
    ]
    resources = flatten([
      for env in local.environment_config : [
        "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.application}-${env.name}-origin-secret-rotate-role",
        "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.application}-${env.name}-listener-rule-organiser-role",
      ]
    ])
  }
}

resource "aws_iam_policy" "origin_secret_rotate_access" {
  name        = "${var.application}-${var.pipeline_name}-pipeline-origin-secret-rotate-access"
  path        = "/${var.application}/codebuild/"
  description = "Allow ${var.application} codebuild job to access lambda resources"
  policy      = data.aws_iam_policy_document.origin_secret_rotate_access.json
}

# Policies for AWS Copilot
data "aws_iam_policy_document" "copilot_assume_role" {
  statement {
    actions = [
      "sts:AssumeRole"
    ]
    resources = [for env in local.environment_config :
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.application}-${env.name}-EnvManagerRole"
    ]
  }

  dynamic "statement" {
    for_each = toset(local.triggers_another_pipeline ? local.triggered_pipeline_environments : [])
    content {
      actions = [
        "sts:AssumeRole"
      ]
      resources = [
        "arn:aws:iam::${local.triggered_account_id}:role/${var.application}-${statement.value.name}-EnvManagerRole"
      ]
    }
  }
}

data "aws_iam_policy_document" "cloudformation" {
  statement {
    actions = [
      "cloudformation:GetTemplate",
      "cloudformation:GetTemplateSummary",
      "cloudformation:DescribeStackSet",
      "cloudformation:UpdateStackSet",
      "cloudformation:DescribeStackSetOperation",
      "cloudformation:ListStackInstances",
      "cloudformation:DescribeStacks",
      "cloudformation:DescribeChangeSet",
      "cloudformation:CreateChangeSet",
      "cloudformation:ExecuteChangeSet",
      "cloudformation:DescribeStackEvents",
      "cloudformation:DeleteStack"
    ]
    resources = [
      "arn:aws:cloudformation:${local.account_region}:stack/${var.application}-*",
      "arn:aws:cloudformation:${local.account_region}:stack/StackSet-${var.application}-infrastructure-*",
      "arn:aws:cloudformation:${local.account_region}:stackset/${var.application}-infrastructure:*",
    ]
  }

  statement {
    actions = [
      "cloudformation:ListExports"
    ]
    resources = ["*"]
  }
}

resource "aws_iam_policy" "cloudformation" {
  name        = "${var.application}-${var.pipeline_name}-pipeline-cloudformation-access"
  path        = "/${var.application}/codebuild/"
  description = "Allow ${var.application} codebuild job to access cloudformation resources"
  policy      = data.aws_iam_policy_document.cloudformation.json
}

data "aws_iam_policy_document" "iam" {
  statement {
    actions = [
      "iam:AttachRolePolicy",
      "iam:DetachRolePolicy",
      "iam:CreatePolicy",
      "iam:DeletePolicy",
      "iam:CreateRole",
      "iam:DeleteRole",
      "iam:TagRole",
      "iam:PutRolePolicy",
      "iam:GetRole",
      "iam:ListRolePolicies",
      "iam:GetRolePolicy",
      "iam:ListAttachedRolePolicies",
      "iam:ListInstanceProfilesForRole",
      "iam:DeleteRolePolicy",
      "iam:UpdateAssumeRolePolicy",
      "iam:TagRole",
    ]
    resources = flatten([for env in local.environment_config : [
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/*-${var.application}-*-conduitEcsTask",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.application}-${env.name}-CFNExecutionRole",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.application}-${env.name}-EnvManagerRole",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/*-S3MigrationRole",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.application}-*-exec",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.application}-*-task",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/*-copy-pipeline-*",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.application}-${env.name}-codebase-pipeline-deploy",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.application}-${env.name}-*-conduit-task-role",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.application}-${env.name}-*-conduit-exec-role",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.application}-${env.name}-invalidate-cache",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.application}-${env.name}-guardduty-*-role",
      ]
    ])
  }

  statement {
    actions = [
      "sts:AssumeRole"
    ]
    resources = ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.application}-${var.pipeline_name}-environment-pipeline-codebuild"]
  }

  statement {
    sid = "AllowUpdatingSharedS3MigrationRoleTrustPolicy"
    actions = [
      "iam:UpdateAssumeRolePolicy"
    ]
    resources = [
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/*-S3MigrationRole"
    ]
  }

  statement {
    sid = "AllowUpdatingPostgresLambdaRoleTrustPolicy"
    actions = [
      "iam:UpdateAssumeRolePolicy"
    ]
    resources = [for environment in local.environment_config : "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${var.application}-${environment.name}-*-lambda-role"]
  }

  statement {
    actions = [
      "iam:AttachRolePolicy",
      "iam:DeleteRolePolicy",
      "iam:DetachRolePolicy",
      "iam:GetRolePolicy",
      "iam:ListAttachedRolePolicies",
      "iam:ListInstanceProfilesForRole",
      "iam:ListRolePolicies",
      "iam:PutRolePolicy",
      "iam:UpdateAssumeRolePolicy",
      "iam:GetPolicy",
      "iam:GetPolicyVersion",
      "iam:CreatePolicyVersion",
      "iam:CreatePolicy",
      "iam:DeletePolicy",
      "iam:DeletePolicyVersion",
      "iam:ListPolicyVersions",
      "iam:TagPolicy"
    ]
    resources = flatten([for environment in local.environment_config : [
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:policy/${var.application}/codebuild/${var.application}-${environment.name}-ecs-permissions",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:policy/${var.application}-${environment.name}-guardduty-*-policy"
      ]
    ])
  }
}

data "aws_iam_policy_document" "codepipeline" {
  statement {
    actions = [
      "codepipeline:GetPipelineState",
      "codepipeline:GetPipelineExecution",
      "codepipeline:ListPipelineExecutions",
      "codepipeline:StopPipelineExecution",
      "codepipeline:UpdatePipeline"
    ]
    resources = [
      "arn:aws:codepipeline:${local.account_region}:${var.application}-${var.pipeline_name}-environment-pipeline"
    ]
  }

  statement {
    actions = [
      "codepipeline:CreatePipeline",
      "codepipeline:DeletePipeline",
      "codepipeline:GetPipeline",
      "codepipeline:UpdatePipeline",
      "codepipeline:ListTagsForResource",
      "codepipeline:TagResource"
    ]
    resources = [
      "arn:aws:codepipeline:${local.account_region}:*-copy-pipeline",
      "arn:aws:codepipeline:${local.account_region}:*-copy-pipeline/*"
    ]
  }

  statement {
    actions = [
      "codebuild:CreateProject",
      "codebuild:BatchGetProjects",
      "codebuild:DeleteProject",
      "codebuild:UpdateProject"
    ]
    resources = [
      "arn:aws:codebuild:${local.account_region}:project/*"
    ]
  }

  statement {
    actions = [
      "scheduler:CreateSchedule",
      "scheduler:UpdateSchedule",
      "scheduler:DeleteSchedule",
      "scheduler:TagResource",
      "scheduler:GetSchedule",
      "scheduler:ListSchedules",
      "scheduler:ListTagsForResource"
    ]
    resources = [
      "arn:aws:scheduler:${local.account_region}:schedule/*"
    ]
  }
}

resource "aws_iam_policy" "iam" {
  name        = "${var.application}-${var.pipeline_name}-pipeline-iam"
  path        = "/${var.application}/codebuild/"
  description = "Allow ${var.application} codebuild job to manage roles"
  policy      = data.aws_iam_policy_document.iam.json
}

resource "aws_iam_policy" "codepipeline" {
  name        = "${var.application}-${var.pipeline_name}-pipeline-codepipeline"
  path        = "/${var.application}/codebuild/"
  description = "Allow ${var.application} codebuild job to codepipelines"
  policy      = data.aws_iam_policy_document.codepipeline.json
}

data "aws_iam_policy_document" "extensions" {
  # checkov:skip=CKV_AWS_111:Permissions required to enable GuardDuty
  # checkov:skip=CKV_AWS_356:Permissions required to enable GuardDuty
  # REDIS
  statement {
    actions = [
      "elasticache:CreateCacheSubnetGroup",
      "elasticache:AddTagsToResource",
      "elasticache:DescribeCacheSubnetGroups",
      "elasticache:ListTagsForResource",
      "elasticache:DeleteCacheSubnetGroup",
      "elasticache:CreateReplicationGroup"
    ]
    resources = [
      "arn:aws:elasticache:${local.account_region}:subnetgroup:*"
    ]
  }


  # SNS
  statement {
    actions = [
      "sns:GetTopicAttributes",
    ]

    resources = [
      "arn:aws:sns:${local.account_region}:*"
    ]
  }

  statement {
    actions = [
      "elasticache:AddTagsToResource",
      "elasticache:CreateReplicationGroup",
      "elasticache:DecreaseReplicaCount",
      "elasticache:DescribeReplicationGroups",
      "elasticache:IncreaseReplicaCount",
      "elasticache:ListTagsForResource",
      "elasticache:ModifyReplicationGroup",
    ]
    resources = [
      "arn:aws:elasticache:${local.account_region}:replicationgroup:*",
      "arn:aws:elasticache:${local.account_region}:parametergroup:*"
    ]
  }

  statement {
    actions = [
      "elasticache:DescribeCacheClusters"
    ]
    resources = [
      "arn:aws:elasticache:${local.account_region}:cluster:*"
    ]
  }

  statement {
    actions = [
      "elasticache:DescribeCacheEngineVersions"
    ]
    effect = "Allow"
    resources = [
      "*"
    ]
    sid = "AllowRedisListVersions"
  }

  # OPENSEARCH
  statement {
    actions = [
      "es:CreateElasticsearchDomain",
      "es:AddTags",
      "es:DescribeDomain",
      "es:DescribeDomainConfig",
      "es:ListTags",
      "es:UpdateDomainConfig",
      "es:UpgradeDomain",
      "es:GetUpgradeStatus"
    ]
    resources = [
      "arn:aws:es:${local.account_region}:domain/*"
    ]
  }

  statement {
    actions = [
      "es:ListVersions"
    ]
    effect = "Allow"
    resources = [
      "*"
    ]
    sid = "AllowOpensearchListVersions"
  }

  statement {
    actions = [
      "iam:CreateServiceLinkedRole" # Required during OpenSearch domain creation
    ]
    effect = "Allow"
    resources = [
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/aws-service-role/opensearchservice.amazonaws.com/AWSServiceRoleForAmazonOpenSearchService"
    ]
    sid = "AllowCreateServiceLinkedRole"
  }

  # S3
  statement {
    actions = [
      "iam:ListAccountAliases"
    ]
    resources = [
      "*"
    ]
  }

  statement {
    actions = [
      "s3:*"
    ]
    resources = [
      "arn:aws:s3:::*"
    ]
  }

  # SNS
  statement {
    effect = "Allow"

    actions = [
      "sns:GetTopicAttributes",
      "sns:ListTagsForResource",
      "sns:SetTopicAttributes",
      "sns:TagResource",
      "sns:DeleteTopic",
      "sns:CreateTopic"
    ]

    resources = [for env in local.environment_config :
      "arn:aws:sns:eu-west-2:${data.aws_caller_identity.current.account_id}:${var.application}-${env.name}-*"
    ]
  }

  statement {
    effect = "Allow"

    actions = [
      "sns:GetSubscriptionAttributes",
      "sns:Unsubscribe",
      "sns:Subscribe"
    ]

    resources = [
      "arn:aws:sns:eu-west-2:*"
    ]

    condition {
      test     = "ForAnyValue:StringLike"
      variable = "aws:PrincipalOrgPaths"
      values   = local.is_prod_account ? local.org_ids.prod : local.org_ids.non_prod
    }
  }

  # SQS
  statement {
    effect = "Allow"

    actions = [
      "sqs:GetQueueAttributes",
      "sqs:ListQueueTags",
      "sqs:TagQueue",
      "sqs:SetQueueAttributes",
      "sqs:DeleteQueue",
      "sqs:CreateQueue"
    ]

    resources = [for env in local.environment_config :
      "arn:aws:sqs:eu-west-2:${data.aws_caller_identity.current.account_id}:${var.application}-${env.name}-*"
    ]
  }

  statement {
    sid    = "GuardDutyMalwareProtectionPlans"
    effect = "Allow"

    actions = [
      "guardduty:CreateMalwareProtectionPlan",
      "guardduty:UpdateMalwareProtectionPlan",
      "guardduty:DeleteMalwareProtectionPlan",
      "guardduty:GetMalwareProtectionPlan",
      "guardduty:ListMalwareProtectionPlans",
      "guardduty:ListTagsForResource",
      "guardduty:TagResource",
      "guardduty:UntagResource"
    ]

    resources = ["*"]
  }
}

resource "aws_iam_policy" "extensions" {
  name        = "${var.application}-${var.pipeline_name}-pipeline-extensions-access"
  path        = "/${var.application}/codebuild/"
  description = "Allow ${var.application} codebuild job to access extension resources"
  policy      = data.aws_iam_policy_document.extensions.json
}

data "aws_iam_policy_document" "cloudwatch_and_logs" {
  # CLOUDWATCH
  statement {
    actions = [
      "cloudwatch:GetDashboard",
      "cloudwatch:PutDashboard",
      "cloudwatch:DeleteDashboards"
    ]
    resources = [for env in local.environment_config :
      "arn:aws:cloudwatch::${data.aws_caller_identity.current.account_id}:dashboard/${var.application}-${env.name}-compute"
    ]
  }

  statement {
    actions = [
      "resource-groups:GetGroup",
      "resource-groups:CreateGroup",
      "resource-groups:Tag",
      "resource-groups:GetGroupQuery",
      "resource-groups:GetGroupConfiguration",
      "resource-groups:GetTags",
      "resource-groups:DeleteGroup"
    ]
    resources = [for env in local.environment_config :
      "arn:aws:resource-groups:${local.account_region}:group/${var.application}-${env.name}-application-insights-resources"
    ]
  }

  statement {
    actions = [
      "applicationinsights:CreateApplication",
      "applicationinsights:TagResource",
      "applicationinsights:DescribeApplication",
      "applicationinsights:ListTagsForResource",
      "applicationinsights:DeleteApplication"
    ]
    resources = [for env in local.environment_config :
      "arn:aws:applicationinsights:${local.account_region}:application/resource-group/${var.application}-${env.name}-application-insights-resources"
    ]
  }

  # LOGGING
  statement {
    actions = [
      "logs:DescribeResourcePolicies",
      "logs:PutResourcePolicy",
      "logs:DeleteResourcePolicy",
      "logs:DescribeLogGroups"
    ]
    resources = [
      "arn:aws:logs:${local.account_region}:log-group::log-stream:"
    ]
  }

  statement {
    actions = [
      "logs:PutSubscriptionFilter"
    ]
    resources = [
      jsondecode(data.aws_ssm_parameter.log-destination-arn.value)["dev"],
      jsondecode(data.aws_ssm_parameter.log-destination-arn.value)["prod"]
    ]
  }

  statement {
    actions = [
      "logs:PutRetentionPolicy",
      "logs:ListTagsLogGroup",
      "logs:ListTagsForResource",
      "logs:DeleteLogGroup",
      "logs:CreateLogGroup",
      "logs:PutSubscriptionFilter",
      "logs:DescribeSubscriptionFilters",
      "logs:DeleteSubscriptionFilter",
      "logs:TagResource",
      "logs:AssociateKmsKey",
      "logs:DescribeLogStreams",
      "logs:DeleteLogStream"
    ]
    resources = [
      "arn:aws:logs:${local.account_region}:log-group:/aws/opensearch/*",
      "arn:aws:logs:${local.account_region}:log-group:/aws/rds/*",
      "arn:aws:logs:${local.account_region}:log-group:/aws/elasticache/*",
      "arn:aws:logs:${local.account_region}:log-group:codebuild/*",
      "arn:aws:logs:${local.account_region}:log-group:/conduit/*"
    ]
  }
}

resource "aws_iam_policy" "cloudwatch_and_logs" {
  name        = "${var.application}-${var.pipeline_name}-pipeline-cloudwatch-and-logs-access"
  path        = "/${var.application}/codebuild/"
  description = "Allow ${var.application} codebuild job to access cloudwatch and log resources"
  policy      = data.aws_iam_policy_document.cloudwatch_and_logs.json
}


# Roles
resource "aws_iam_role" "environment_pipeline_codepipeline" {
  name               = "${var.application}-${var.pipeline_name}-environment-pipeline-codepipeline"
  assume_role_policy = data.aws_iam_policy_document.assume_codepipeline_role.json
  tags               = local.tags
}

resource "aws_iam_role" "environment_pipeline_codebuild" {
  name               = "${var.application}-${var.pipeline_name}-environment-pipeline-codebuild"
  assume_role_policy = data.aws_iam_policy_document.assume_codebuild_role.json
  tags               = local.tags
}

resource "aws_iam_role_policy_attachment" "attach_iam_policy" {
  role       = aws_iam_role.environment_pipeline_codebuild.name
  policy_arn = aws_iam_policy.iam.arn
}

resource "aws_iam_role_policy_attachment" "attach_cloudformation_policy" {
  role       = aws_iam_role.environment_pipeline_codebuild.name
  policy_arn = aws_iam_policy.cloudformation.arn
}

resource "aws_iam_role_policy_attachment" "attach_codepipeline_policy" {
  role       = aws_iam_role.environment_pipeline_codebuild.name
  policy_arn = aws_iam_policy.codepipeline.arn
}

resource "aws_iam_role_policy_attachment" "attach_postgres_policy" {
  role       = aws_iam_role.environment_pipeline_codebuild.name
  policy_arn = aws_iam_policy.postgres.arn
}

resource "aws_iam_role_policy_attachment" "attach_load_balancer_policy" {
  role       = aws_iam_role.environment_pipeline_codebuild.name
  policy_arn = aws_iam_policy.load_balancer.arn
}

resource "aws_iam_role_policy_attachment" "attach_ecs_policy" {
  role       = aws_iam_role.environment_pipeline_codebuild.name
  policy_arn = aws_iam_policy.ecs.arn
}

resource "aws_iam_role_policy_attachment" "attach_origin_secret_rotate_policy" {
  role       = aws_iam_role.environment_pipeline_codebuild.name
  policy_arn = aws_iam_policy.origin_secret_rotate_access.arn
}

resource "aws_iam_role_policy_attachment" "attach_extensions_policy" {
  role       = aws_iam_role.environment_pipeline_codebuild.name
  policy_arn = aws_iam_policy.extensions.arn
}

resource "aws_iam_role_policy_attachment" "attach_cloudwatch_and_logs_policy" {
  role       = aws_iam_role.environment_pipeline_codebuild.name
  policy_arn = aws_iam_policy.cloudwatch_and_logs.arn
}


# Inline policies
resource "aws_iam_role_policy" "artifact_store_access_for_environment_codepipeline" {
  name   = "${var.application}-${var.pipeline_name}-artifact-store-access-for-environment-codepipeline"
  role   = aws_iam_role.environment_pipeline_codepipeline.name
  policy = data.aws_iam_policy_document.access_artifact_store.json
}

resource "aws_iam_role_policy" "artifact_store_access_for_environment_codebuild" {
  name   = "${var.application}-${var.pipeline_name}-artifact-store-access-for-environment-codebuild"
  role   = aws_iam_role.environment_pipeline_codebuild.name
  policy = data.aws_iam_policy_document.access_artifact_store.json
}

resource "aws_iam_role_policy" "log_access_for_environment_codebuild" {
  name   = "${var.application}-${var.pipeline_name}-log-access-for-environment-codebuild"
  role   = aws_iam_role.environment_pipeline_codebuild.name
  policy = data.aws_iam_policy_document.write_environment_pipeline_codebuild_logs.json
}

# Terraform state access
resource "aws_iam_role_policy" "state_bucket_access_for_environment_codebuild" {
  name   = "${var.application}-${var.pipeline_name}-state-bucket-access-for-environment-codebuild"
  role   = aws_iam_role.environment_pipeline_codebuild.name
  policy = data.aws_iam_policy_document.state_bucket_access.json
}

resource "aws_iam_role_policy" "state_kms_key_access_for_environment_codebuild" {
  name   = "${var.application}-${var.pipeline_name}-state-kms-key-access-for-environment-codebuild"
  role   = aws_iam_role.environment_pipeline_codebuild.name
  policy = data.aws_iam_policy_document.state_kms_key_access.json
}

resource "aws_iam_role_policy" "state_dynamo_db_access_for_environment_codebuild" {
  name   = "${var.application}-${var.pipeline_name}-state-dynamo-db-access-for-environment-codebuild"
  role   = aws_iam_role.environment_pipeline_codebuild.name
  policy = data.aws_iam_policy_document.state_dynamo_db_access.json
}

# VPC and Subnets
resource "aws_iam_role_policy" "ec2_read_access_for_environment_codebuild" {
  name   = "${var.application}-${var.pipeline_name}-ec2-read-access-for-environment-codebuild"
  role   = aws_iam_role.environment_pipeline_codebuild.name
  policy = data.aws_iam_policy_document.ec2_read_access.json
}

resource "aws_iam_role_policy" "ssm_read_access_for_environment_codebuild" {
  name   = "${var.application}-${var.pipeline_name}-ssm-read-access-for-environment-codebuild"
  role   = aws_iam_role.environment_pipeline_codebuild.name
  policy = data.aws_iam_policy_document.ssm_read_access.json
}

# Assume DNS account role
resource "aws_iam_role_policy" "dns_account_assume_role_for_environment_codebuild" {
  name   = "${var.application}-${var.pipeline_name}-dns-account-assume-role-for-environment-codebuild"
  role   = aws_iam_role.environment_pipeline_codebuild.name
  policy = data.aws_iam_policy_document.dns_account_assume_role.json
}

resource "aws_iam_role_policy" "certificate_for_environment_codebuild" {
  name   = "${var.application}-${var.pipeline_name}-certificate-for-environment-codebuild"
  role   = aws_iam_role.environment_pipeline_codebuild.name
  policy = data.aws_iam_policy_document.certificate.json
}

resource "aws_iam_role_policy" "security_group_for_environment_codebuild" {
  name   = "${var.application}-${var.pipeline_name}-security-group-for-environment-codebuild"
  role   = aws_iam_role.environment_pipeline_codebuild.name
  policy = data.aws_iam_policy_document.security_group.json
}

resource "aws_iam_role_policy" "vpc_endpoints_for_environment_codebuild" {
  name   = "${var.application}-${var.pipeline_name}-vpc-endpoints-for-environment-codebuild"
  role   = aws_iam_role.environment_pipeline_codebuild.name
  policy = data.aws_iam_policy_document.vpc_endpoints.json
}

resource "aws_iam_role_policy" "ssm_parameter_for_environment_codebuild" {
  name   = "${var.application}-${var.pipeline_name}-ssm-parameter-for-environment-codebuild"
  role   = aws_iam_role.environment_pipeline_codebuild.name
  policy = data.aws_iam_policy_document.ssm_parameter.json
}

resource "aws_iam_role_policy" "kms_key_for_environment_codebuild" {
  name   = "${var.application}-${var.pipeline_name}-kms-key-for-environment-codebuild"
  role   = aws_iam_role.environment_pipeline_codebuild.name
  policy = data.aws_iam_policy_document.kms_key.json
}

resource "aws_iam_role_policy" "copilot_assume_role_for_environment_codebuild" {
  name   = "${var.application}-${var.pipeline_name}-copilot-assume-role-for-environment-codebuild"
  role   = aws_iam_role.environment_pipeline_codebuild.name
  policy = data.aws_iam_policy_document.copilot_assume_role.json
}

########### TRIGGERED PIPELINE RESOURCES ##########

#------PROD-TARGET-ACCOUNT------
resource "aws_iam_role" "trigger_pipeline" {
  for_each           = local.set_of_triggering_pipeline_names
  name               = "${var.application}-${var.pipeline_name}-trigger-pipeline-from-${each.value}"
  assume_role_policy = data.aws_iam_policy_document.assume_trigger_pipeline.json
  tags               = local.tags
}

data "aws_iam_policy_document" "assume_trigger_pipeline" {
  statement {
    effect = "Allow"
    principals {
      type        = "AWS"
      identifiers = local.triggering_pipeline_role_arns
    }
    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role_policy" "trigger_pipeline" {
  for_each = local.set_of_triggering_pipeline_names
  name     = "${var.application}-${var.pipeline_name}-trigger-pipeline-from-${each.value}"
  role     = aws_iam_role.trigger_pipeline[each.value].name
  policy   = data.aws_iam_policy_document.trigger_pipeline[each.value].json
}

data "aws_iam_policy_document" "trigger_pipeline" {
  for_each = local.set_of_triggering_pipeline_names
  statement {
    actions = [
      "codepipeline:StartPipelineExecution",
    ]
    resources = [
      aws_codepipeline.environment_pipeline.arn
    ]
  }
}

resource "aws_iam_role_policy" "assume_role_for_copilot_env_commands" {
  for_each = toset(local.triggered_by_another_pipeline ? [""] : [])
  name     = "${var.application}-${var.pipeline_name}-assume-role-for-copilot-env-commands"
  role     = aws_iam_role.environment_pipeline_codebuild.name
  policy   = data.aws_iam_policy_document.assume_role_for_copilot_env_commands_policy_document[""].json
}

data "aws_iam_policy_document" "assume_role_for_copilot_env_commands_policy_document" {
  for_each = toset(local.triggered_by_another_pipeline ? [""] : [])
  statement {
    actions = [
      "sts:AssumeRole"
    ]
    resources = local.triggering_pipeline_role_arns
  }

  statement {
    actions = [
      "kms:*",
    ]
    resources = [
      "arn:aws:kms:${data.aws_region.current.region}:${local.triggering_account_id}:key/*"
    ]
  }

  statement {
    actions = [
      "s3:*",
    ]
    resources = [
      "arn:aws:s3:::stackset-${var.application}-*-pipelinebuiltartifactbuc-*"
    ]
  }
}

#------NON-PROD-SOURCE-ACCOUNT------

resource "aws_iam_role_policy" "assume_role_to_trigger_pipeline_policy" {
  for_each = toset(local.triggers_another_pipeline ? [""] : [])
  name     = "${var.application}-${var.pipeline_name}-assume-role-to-trigger-codepipeline-policy"
  role     = aws_iam_role.environment_pipeline_codebuild.name
  policy   = data.aws_iam_policy_document.assume_role_to_trigger_codepipeline_policy_document[""].json
}

data "aws_iam_policy_document" "assume_role_to_trigger_codepipeline_policy_document" {
  for_each = toset(local.triggers_another_pipeline ? [""] : [])
  statement {
    actions = [
      "sts:AssumeRole"
    ]
    resources = [local.triggered_pipeline_account_role]
  }
}
