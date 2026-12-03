resource "aws_vpclattice_service" "this" {
  name = var.service.name

  auth_type = var.policy != null ? "AWS_IAM" : "NONE"

  custom_domain_name   = var.service.custom_domain_name
  certificate_arn      = var.service.certificate_arn
  idle_timeout_seconds = var.service.idle_timeout_seconds

  tags = var.service.tags
}

resource "aws_vpclattice_service_network_service_association" "this" {
  service_identifier         = aws_vpclattice_service.this.id
  service_network_identifier = var.service.vpclattice_service_network_arn
}

resource "aws_vpclattice_auth_policy" "this" {
  count = var.policy != null ? 1 : 0

  resource_identifier = aws_vpclattice_service.this.arn
  policy              = jsonencode(var.policy)
}

resource "aws_vpclattice_target_group" "this" {
  name = substr("${var.service.name}-tg", 0, 40)
  type = "ALB"

  config {
    protocol = var.target_alb_protocol
    port     = var.target_alb_port
  }

  tags = var.service.tags
}

resource "aws_vpclattice_target_group_attachment" "this" {
  target_group_identifier = aws_vpclattice_target_group.this.id

  target {
    id   = var.target_alb_arn
    port = var.target_alb_port
  }
}

resource "aws_vpclattice_listener" "this" {
  name               = var.listener.name
  protocol           = var.listener.protocol
  port               = var.listener.port
  service_identifier = aws_vpclattice_service.this.id

  default_action {
    forward {
      target_groups {
        target_group_identifier = aws_vpclattice_target_group.this.id
      }
    }
  }

  tags = var.service.tags
}