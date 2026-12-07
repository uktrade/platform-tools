data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

locals {
  serve_static_domain = var.environment == "prod" ? "${var.config.bucket_name}.${var.application}.prod.uktrade.digital" : "${var.config.bucket_name}.${var.environment}.${var.application}.uktrade.digital"
  ssm_param_name      = coalesce(var.config.serve_static_param_name, "STATIC_S3_ENDPOINT")
}

resource "aws_s3_bucket" "this" {
  # checkov:skip=CKV_AWS_144: Cross Region Replication not Required
  # checkov:skip=CKV2_AWS_62: Requires wider discussion around log/event ingestion before implementing. To be picked up on conclusion of DBTP-974
  # checkov:skip=CKV_AWS_18:  Requires wider discussion around log/event ingestion before implementing. To be picked up on conclusion of DBTP-974
  bucket = var.config.serve_static_content ? local.serve_static_domain : var.config.bucket_name

  tags = local.tags
}

data "aws_iam_policy_document" "bucket-policy" {
  statement {
    principals {
      type        = "*"
      identifiers = ["*"]
    }

    actions = [
      "s3:*",
    ]

    effect = "Deny"

    condition {
      test     = "Bool"
      variable = "aws:SecureTransport"

      values = [
        "false",
      ]
    }

    resources = [
      aws_s3_bucket.this.arn,
      "${aws_s3_bucket.this.arn}/*",
    ]
  }

  dynamic "statement" {
    for_each = coalesce(var.config.external_role_access, {})
    content {
      effect = "Allow"
      actions = flatten([
        statement.value.read ? ["s3:Get*", "s3:ListBucket"] : [],
        statement.value.write ? ["s3:Put*"] : [],
      ])
      principals {
        identifiers = [statement.value.role_arn]
        type        = "AWS"
      }
      resources = [aws_s3_bucket.this.arn, "${aws_s3_bucket.this.arn}/*"]
    }
  }

  dynamic "statement" {
    for_each = coalesce(var.config.cross_environment_service_access, {})
    content {
      effect = "Allow"
      actions = flatten([
        statement.value.read ? ["s3:Get*", "s3:ListBucket"] : [],
        statement.value.write ? ["s3:Put*"] : [],
      ])
      principals {
        identifiers = ["*"]
        type        = "AWS"
      }
      condition {
        test = "StringLike"
        values = [
          "arn:aws:iam::${statement.value.account}:role/${var.application}-${statement.value.environment}-${statement.value.service}-TaskRole-*", #ECS task role name convention used by AWS Copilot
          "arn:aws:iam::${statement.value.account}:role/${var.application}-${statement.value.environment}-${statement.value.service}-ecs-task"
        ]
        variable = "aws:PrincipalArn"
      }
      resources = [aws_s3_bucket.this.arn, "${aws_s3_bucket.this.arn}/*"]
    }
  }

  dynamic "statement" {
    for_each = var.config.guardduty.enabled ? [1] : []

    content {
      sid    = var.config.guardduty.enforce_strict_bucket_policy ? "NoReadUnlessClean" : "NoReadIfThreatsFound"
      effect = "Deny"

      not_principals {
        type = "AWS"
        identifiers = [
          aws_iam_role.guardduty[0].arn,
          "arn:aws:sts::${data.aws_caller_identity.current.account_id}:assumed-role/${aws_iam_role.guardduty[0].name}/GuardDutyMalwareProtection"
        ]
      }

      actions = [
        "s3:GetObject",
        "s3:GetObjectVersion"
      ]

      resources = [
        "${aws_s3_bucket.this.arn}/*"
      ]

      condition {
        test     = var.config.guardduty.enforce_strict_bucket_policy ? "StringNotEquals" : "StringEquals"
        variable = "s3:ExistingObjectTag/GuardDutyMalwareScanStatus"
        values   = var.config.guardduty.enforce_strict_bucket_policy ? ["NO_THREATS_FOUND"] : ["THREATS_FOUND"]
      }
    }
  }

  dynamic "statement" {
    for_each = var.config.guardduty.enabled ? [1] : []

    content {
      sid    = "OnlyGuardDutyCanTagScanStatus"
      effect = "Deny"

      not_principals {
        type = "AWS"
        identifiers = [
          aws_iam_role.guardduty[0].arn,
          "arn:aws:sts::${data.aws_caller_identity.current.account_id}:assumed-role/${aws_iam_role.guardduty[0].name}/GuardDutyMalwareProtection"
        ]
      }

      actions = [
        "s3:PutObjectTagging"
      ]

      resources = [
        "${aws_s3_bucket.this.arn}/*"
      ]

      condition {
        test     = "ForAnyValue:StringEquals"
        variable = "s3:RequestObjectTagKeys"
        values = [
          "GuardDutyMalwareScanStatus"
        ]
      }
    }
  }
}

resource "aws_s3_bucket_policy" "bucket-policy" {
  count = var.config.serve_static_content ? 0 : 1

  bucket = aws_s3_bucket.this.id
  policy = data.aws_iam_policy_document.bucket-policy.json
}

resource "aws_s3_bucket_versioning" "this-versioning" {
  bucket = aws_s3_bucket.this.id

  versioning_configuration {
    status = var.config.versioning ? "Enabled" : "Disabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "lifecycle-configuration" {
  bucket = aws_s3_bucket.this.id

  rule {
    id     = "intelligent-tiering"
    status = "Enabled"

    filter {}

    abort_incomplete_multipart_upload {
      days_after_initiation = 7
    }

    transition {
      days          = 0
      storage_class = "INTELLIGENT_TIERING"
    }
  }

  # checkov:skip=CKV_AWS_300: Ensure S3 lifecycle configuration sets period for aborting failed uploads
  dynamic "rule" {
    for_each = var.config.lifecycle_rules != null ? var.config.lifecycle_rules : []
    content {
      id = "rule-${index(var.config.lifecycle_rules, rule.value) + 1}"

      filter {
        prefix = rule.value.filter_prefix
      }
      expiration {
        days = rule.value.expiration_days
      }
      status = coalesce(rule.value.enabled, false) ? "Enabled" : "Disabled"
    }
  }

  dynamic "rule" {
    for_each = var.config.guardduty.enabled ? [1] : []

    content {
      id     = "delete-malicious-objects"
      status = "Enabled"

      filter {
        tag {
          key   = "GuardDutyMalwareScanStatus"
          value = "THREATS_FOUND"
        }
      }

      expiration {
        days = 60
      }

      dynamic "noncurrent_version_expiration" {
        for_each = coalesce(var.config.versioning, false) ? [1] : []

        content {
          noncurrent_days = 1
        }
      }
    }
  }
}

data "aws_iam_policy_document" "key-policy" {
  count = var.config.serve_static_content ? 0 : 1
  statement {
    sid       = "Enable IAM User Permissions"
    effect    = "Allow"
    actions   = ["kms:*"]
    resources = [aws_kms_key.kms-key[0].arn]
    principals {
      identifiers = ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"]
      type        = "AWS"
    }
  }

  dynamic "statement" {
    for_each = coalesce(var.config.external_role_access, {})
    content {
      effect = "Allow"
      actions = flatten([
        statement.value.read ? ["kms:Decrypt"] : [],
        statement.value.write ? ["kms:GenerateDataKey"] : [],
        statement.value.encrypt ? ["kms:Encrypt", "kms:ReEncrypt*"] : []
      ])
      principals {
        identifiers = [statement.value.role_arn]
        type        = "AWS"
      }
      resources = [aws_kms_key.kms-key[0].arn]
    }
  }

  dynamic "statement" {
    for_each = coalesce(var.config.cross_environment_service_access, {})
    content {
      effect = "Allow"
      actions = flatten([
        statement.value.read ? ["kms:Decrypt"] : [],
        statement.value.write ? ["kms:GenerateDataKey"] : [],
      ])
      principals {
        identifiers = ["*"]
        type        = "AWS"
      }
      condition {
        test = "StringLike"
        values = [
          "arn:aws:iam::${statement.value.account}:role/${var.application}-${statement.value.environment}-${statement.value.service}-TaskRole-*", #ECS task role name convention used by AWS Copilot
          "arn:aws:iam::${statement.value.account}:role/${var.application}-${statement.value.environment}-${statement.value.service}-ecs-task"
        ]
        variable = "aws:PrincipalArn"
      }
      resources = [aws_kms_key.kms-key[0].arn]
    }
  }
}

resource "aws_kms_key_policy" "key-policy" {
  count  = var.config.serve_static_content ? 0 : 1
  key_id = aws_kms_key.kms-key[0].id
  policy = data.aws_iam_policy_document.key-policy[0].json
}

resource "aws_kms_key" "kms-key" {
  count = var.config.serve_static_content ? 0 : 1

  # checkov:skip=CKV_AWS_7:We are not currently rotating the keys
  description = "KMS Key for S3 encryption"
  tags        = local.tags
}

resource "aws_kms_alias" "s3-bucket" {
  count = var.config.serve_static_content ? 0 : 1

  depends_on    = [aws_kms_key.kms-key]
  name          = "alias/${local.kms_alias_name}"
  target_key_id = aws_kms_key.kms-key[0].id
}

resource "aws_s3_bucket_server_side_encryption_configuration" "encryption-config" {
  count = var.config.serve_static_content ? 0 : 1

  # checkov:skip=CKV2_AWS_67:We are not currently rotating the keys
  bucket = aws_s3_bucket.this.id

  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = aws_kms_key.kms-key[0].arn
      sse_algorithm     = "aws:kms"
    }
  }
}

resource "aws_s3_bucket_object_lock_configuration" "object-lock-config" {
  count = var.config.retention_policy != null ? 1 : 0

  bucket = aws_s3_bucket.this.id

  rule {
    default_retention {
      mode  = var.config.retention_policy.mode
      days  = lookup(var.config.retention_policy, "days", null)
      years = lookup(var.config.retention_policy, "years", null)
    }
  }
}

// create objects based on the config.objects key
resource "aws_s3_object" "object" {
  for_each = {
    for item in coalesce(var.config.objects, []) : item.key => {
      body         = item.body
      content_type = item.content_type
    }
  }

  bucket  = aws_s3_bucket.this.id
  key     = each.key
  content = each.value.body

  content_type = each.value.content_type

  kms_key_id             = var.config.serve_static_content ? null : aws_kms_key.kms-key[0].arn
  server_side_encryption = var.config.serve_static_content ? null : "aws:kms"

  lifecycle {
    ignore_changes = [
      tags["GuardDutyMalwareScanStatus"],
      tags_all["GuardDutyMalwareScanStatus"]
    ]
  }
}


resource "aws_s3_bucket_public_access_block" "public_access_block" {
  bucket                  = aws_s3_bucket.this.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# # Attach a bucket policy to allow CloudFront to access the bucket
resource "aws_s3_bucket_policy" "cloudfront_bucket_policy" {
  count = var.config.serve_static_content ? 1 : 0

  bucket = aws_s3_bucket.this.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "cloudfront.amazonaws.com"
        }
        Action   = "s3:GetObject"
        Resource = ["${aws_s3_bucket.this.arn}/*", aws_s3_bucket.this.arn]
        Condition = {
          # We trust any CDN in the relevant AWS account (dev or live).
          # TODO(DBTP-2714): Restrict access so that only the CDN that points
          # at this bucket is trusted.
          StringLike = {
            "AWS:SourceArn" = "arn:aws:cloudfront::${var.cdn_account_id}:distribution/*"
          }
        }
      }
    ]
  })
}

resource "aws_kms_key" "s3-ssm-kms-key" {
  count               = var.config.serve_static_content ? 1 : 0
  description         = "KMS Key for ${var.application}-${var.environment} S3 module SSM parameter encryption"
  enable_key_rotation = true
  tags                = local.tags
}

resource "aws_kms_key_policy" "s3-ssm-kms-key-policy" {
  count  = var.config.serve_static_content ? 1 : 0
  key_id = aws_kms_key.s3-ssm-kms-key[0].id
  policy = data.aws_iam_policy_document.s3-ssm-kms-key-policy-document[0].json
}

data "aws_iam_policy_document" "s3-ssm-kms-key-policy-document" {
  count   = var.config.serve_static_content ? 1 : 0
  version = "2012-10-17"

  statement {
    sid       = "Enable SSM Permissions"
    effect    = "Allow"
    actions   = ["kms:GenerateDataKey*", "kms:Decrypt"]
    resources = [aws_kms_key.s3-ssm-kms-key[0].arn]
    principals {
      type        = "Service"
      identifiers = ["ssm.amazonaws.com"]
    }
    condition {
      test     = "StringEquals"
      variable = "kms:EncryptionContext:aws:ssm:parameterName"
      values = [
        "/copilot/${var.application}/${var.environment}/secrets/${local.ssm_param_name}",
      ]
    }
  }

  statement {
    sid     = "AllowKeyAdminByRoot"
    effect  = "Allow"
    actions = ["kms:*"]
    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"]
    }
    resources = [aws_kms_key.s3-ssm-kms-key[0].arn]
  }

  statement {
    sid     = "AllowKeyAdminBySSOAdministrator"
    effect  = "Allow"
    actions = ["kms:*"]
    principals {
      type        = "AWS"
      identifiers = ["*"]
    }
    condition {
      test     = "StringLike"
      variable = "aws:PrincipalArn"
      values = [
        "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/aws-reserved/sso.amazonaws.com/${data.aws_region.current.region}/AWSReservedSSO_AdministratorAccess_*"
      ]
    }
    resources = [aws_kms_key.s3-ssm-kms-key[0].arn]
  }
}

resource "aws_ssm_parameter" "cloudfront_alias" {
  count = var.config.serve_static_content ? 1 : 0

  name   = "/copilot/${var.application}/${var.environment}/secrets/${local.ssm_param_name}"
  type   = "SecureString"
  value  = local.serve_static_domain
  key_id = aws_kms_key.s3-ssm-kms-key[0].arn

  tags = local.tags
}

# Only supported for non-static S3 buckets
module "data_migration" {
  count = local.has_data_migration_import_enabled ? 1 : 0

  source = "../data-migration"

  depends_on = [
    aws_s3_bucket.this,
    aws_kms_key.kms-key
  ]

  sources = coalesce(var.config.data_migration.import_sources, [var.config.data_migration.import])

  destination_bucket_identifier = aws_s3_bucket.this.id
  destination_kms_key_arn       = aws_kms_key.kms-key[0].arn
  destination_bucket_arn        = aws_s3_bucket.this.arn
}

#################################
# GuardDuty Config
#################################
data "aws_iam_policy_document" "guardduty_assume_role_policy" {
  count = var.config.guardduty.enabled ? 1 : 0

  statement {
    effect = "Allow"

    actions = [
      "sts:AssumeRole"
    ]

    principals {
      type = "Service"
      identifiers = [
        "malware-protection-plan.guardduty.amazonaws.com"
      ]
    }
  }
}

data "aws_iam_policy_document" "guardduty_policy" {
  count = var.config.guardduty.enabled ? 1 : 0

  statement {
    sid    = "AllowMalwareScan"
    effect = "Allow"

    actions = [
      "s3:GetObject",
      "s3:GetObjectVersion"
    ]

    resources = [
      "${aws_s3_bucket.this.arn}/*"
    ]
  }

  statement {
    sid    = "AllowPostScanTag"
    effect = "Allow"

    actions = [
      "s3:PutObjectTagging",
      "s3:GetObjectTagging",
      "s3:PutObjectVersionTagging",
      "s3:GetObjectVersionTagging"
    ]

    resources = [
      "${aws_s3_bucket.this.arn}/*"
    ]
  }

  statement {
    sid    = "AllowEnableS3EventBridgeEvents"
    effect = "Allow"

    actions = [
      "s3:PutBucketNotification",
      "s3:GetBucketNotification"
    ]

    resources = [
      aws_s3_bucket.this.arn
    ]
  }

  statement {
    sid    = "AllowManagedRuleToSendS3EventsToGuardDuty"
    effect = "Allow"

    actions = [
      "events:PutRule",
      "events:DeleteRule",
      "events:PutTargets",
      "events:RemoveTargets"
    ]

    resources = [
      "arn:aws:events:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:rule/DO-NOT-DELETE-AmazonGuardDutyMalwareProtectionS3*"
    ]

    condition {
      test     = "StringLike"
      variable = "events:ManagedBy"
      values = [
        "malware-protection-plan.guardduty.amazonaws.com"
      ]
    }
  }

  statement {
    sid    = "AllowGuardDutyToMonitorEventBridgeManagedRule"
    effect = "Allow"

    actions = [
      "events:DescribeRule",
      "events:ListTargetsByRule"
    ]

    resources = [
      "arn:aws:events:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:rule/DO-NOT-DELETE-AmazonGuardDutyMalwareProtectionS3*"
    ]
  }

  statement {
    sid    = "AllowPutValidationObject"
    effect = "Allow"

    actions = [
      "s3:PutObject"
    ]

    resources = [
      "${aws_s3_bucket.this.arn}/malware-protection-resource-validation-object"
    ]
  }

  statement {
    sid    = "AllowCheckBucketOwnership"
    effect = "Allow"

    actions = [
      "s3:ListBucket"
    ]

    resources = [
      aws_s3_bucket.this.arn
    ]
  }

  dynamic "statement" {
    for_each = var.config.serve_static_content ? [] : [1]

    content {
      sid    = "AllowDecryptForMalwareScan"
      effect = "Allow"

      actions = [
        "kms:Decrypt",
        "kms:GenerateDataKey"
      ]

      resources = [
        aws_kms_key.kms-key[0].arn
      ]

      condition {
        test     = "StringLike"
        variable = "kms:ViaService"
        values = [
          "s3.${data.aws_region.current.region}.amazonaws.com"
        ]
      }
    }
  }
}

resource "aws_iam_policy" "guardduty" {
  count = var.config.guardduty.enabled ? 1 : 0

  name        = "${var.application}-${var.environment}-guardduty-${substr(aws_s3_bucket.this.id, 0, 16)}-policy"
  description = "Policy for GuardDuty to scan and tag objects within the ${aws_s3_bucket.this.id} bucket."
  policy      = data.aws_iam_policy_document.guardduty_policy[0].json

  tags = local.tags
}

resource "aws_iam_role" "guardduty" {
  count = var.config.guardduty.enabled ? 1 : 0

  name               = "${var.application}-${var.environment}-guardduty-${substr(aws_s3_bucket.this.id, 0, 16)}-role"
  assume_role_policy = data.aws_iam_policy_document.guardduty_assume_role_policy[0].json

  tags = local.tags
}

resource "aws_iam_role_policy_attachment" "guardduty" {
  count = var.config.guardduty.enabled ? 1 : 0

  role       = aws_iam_role.guardduty[0].name
  policy_arn = aws_iam_policy.guardduty[0].arn
}

resource "aws_guardduty_malware_protection_plan" "this" {
  count = var.config.guardduty.enabled ? 1 : 0

  role = aws_iam_role.guardduty[0].arn

  protected_resource {
    s3_bucket {
      bucket_name = aws_s3_bucket.this.id
    }
  }

  actions {
    tagging {
      status = "ENABLED"
    }
  }

  tags = local.tags
}