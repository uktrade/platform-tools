data "aws_iam_policy_document" "read_origin_verify_secret_assume" {
  for_each = toset(local.cdn_enabled ? [""] : [])

  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${var.dns_account_id}:root"]
    }

    condition {
      test     = "ArnLike"
      variable = "aws:PrincipalArn"
      values   = ["arn:aws:iam::${var.dns_account_id}:role/github-oidc-platform-public-ingress-*-role"]
    }
  }
}

resource "aws_iam_role" "read_origin_verify_secret" {
  for_each           = toset(local.cdn_enabled ? [""] : [])
  name               = "${var.application}-${var.environment}-read-origin-verify-secret"
  assume_role_policy = data.aws_iam_policy_document.read_origin_verify_secret_assume[""].json
  tags               = local.tags
}

data "aws_iam_policy_document" "read_origin_verify_secret" {
  for_each = toset(local.cdn_enabled ? [""] : [])

  statement {
    effect = "Allow"
    actions = [
      "secretsmanager:DescribeSecret",
      "secretsmanager:GetSecretValue",
      "secretsmanager:GetResourcePolicy",
    ]
    resources = [aws_secretsmanager_secret.origin-verify-secret[""].arn]
  }

  statement {
    effect    = "Allow"
    actions   = ["kms:Decrypt"]
    resources = [aws_kms_key.origin_verify_secret_key[""].arn]
  }
}

resource "aws_iam_role_policy" "read_origin_verify_secret" {
  for_each = toset(local.cdn_enabled ? [""] : [])
  name     = "read-origin-verify-secret"
  role     = aws_iam_role.read_origin_verify_secret[""].id
  policy   = data.aws_iam_policy_document.read_origin_verify_secret[""].json
}
