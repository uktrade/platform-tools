mock_provider "aws" {}

variables {
  config = yamldecode(
    file("examples/complete.yml")
  )
}

run "complete_configuration" {
  command = plan

  variables {
    service        = var.config.service
    target_alb_arn = var.config.target_alb_arn
    policy         = var.config.policy
  }

  #
  # aws_vpclattice_service
  #
  assert {
    condition     = aws_vpclattice_service.this.name == var.config.service.name
    error_message = "Invalid service name"
  }

  assert {
    condition     = aws_vpclattice_service.this.auth_type == "AWS_IAM"
    error_message = "auth_type should be AWS_IAM when a policy is supplied"
  }

  assert {
    condition     = aws_vpclattice_service.this.custom_domain_name == var.config.service.custom_domain_name
    error_message = "Custom domain not configured correctly"
  }

  assert {
    condition     = aws_vpclattice_service.this.certificate_arn == var.config.service.certificate_arn
    error_message = "Certificate ARN not configured correctly"
  }

  assert {
    condition     = aws_vpclattice_service.this.idle_timeout_seconds == var.config.service.idle_timeout_seconds
    error_message = "Invalid idle timeout"
  }

  assert {
    condition     = jsonencode(aws_vpclattice_service.this.tags) == jsonencode(var.config.service.tags)
    error_message = "Invalid service tags"
  }

  #
  # aws_vpclattice_service_network_service_association
  #
  assert {
    condition     = aws_vpclattice_service_network_service_association.this.service_network_identifier == var.config.service.vpclattice_service_network_arn
    error_message = "Invalid service network association"
  }

  #
  # aws_vpclattice_auth_policy
  #
  assert {
    condition     = length(aws_vpclattice_auth_policy.this) == 1
    error_message = "Auth policy should be created"
  }

  #
  # aws_vpclattice_target_group
  #
  assert {
    condition     = aws_vpclattice_target_group.this.name == "${var.config.service.name}-tg"
    error_message = "Invalid target group name"
  }

  assert {
    condition     = aws_vpclattice_target_group.this.type == "ALB"
    error_message = "Target group type should be ALB"
  }

  assert {
    condition     = aws_vpclattice_target_group.this.config[0].protocol == "HTTPS"
    error_message = "Invalid target group protocol"
  }

  assert {
    condition     = aws_vpclattice_target_group.this.config[0].port == 443
    error_message = "Invalid target group port"
  }

  assert {
    condition     = jsonencode(aws_vpclattice_target_group.this.tags) == jsonencode(var.config.service.tags)
    error_message = "Invalid target group tags"
  }

  #
  # aws_vpclattice_target_group_attachment
  #
  assert {
    condition     = aws_vpclattice_target_group_attachment.this.target[0].id == var.config.target_alb_arn
    error_message = "Invalid target ALB ARN"
  }

  assert {
    condition     = aws_vpclattice_target_group_attachment.this.target[0].port == 443
    error_message = "Invalid target attachment port"
  }

  #
  # aws_vpclattice_listener
  #
  assert {
    condition     = aws_vpclattice_listener.this.name == "${var.config.service.name}-ltr"
    error_message = "Invalid listener name"
  }

  assert {
    condition     = aws_vpclattice_listener.this.protocol == "HTTPS"
    error_message = "Invalid listener protocol"
  }

  assert {
    condition     = aws_vpclattice_listener.this.port == 443
    error_message = "Invalid listener port"
  }

  assert {
    condition     = jsonencode(aws_vpclattice_listener.this.tags) == jsonencode(var.config.service.tags)
    error_message = "Invalid listener tags"
  }
}