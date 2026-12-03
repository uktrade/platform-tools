mock_provider "aws" {}

variables {
  service = {
    name                           = "orders"
    vpclattice_service_network_arn = "arn:aws:vpc-lattice:eu-west-2:123456789012:servicenetwork/sn-1234567890abcdef"
    idle_timeout_seconds           = 120

    tags = {
      Application = "orders"
      Environment = "dev"
    }
  }

  target_alb_arn      = "arn:aws:elasticloadbalancing:eu-west-2:123456789012:loadbalancer/app/orders-alb/1234567890abcdef"
  target_alb_protocol = "HTTPS"
  target_alb_port     = 443

  policy = null
}

run "vpclattice_service_no_auth" {
  command = plan

  assert {
    condition     = aws_vpclattice_service.this.name == "orders"
    error_message = "Invalid service name"
  }

  assert {
    condition     = aws_vpclattice_service.this.auth_type == "NONE"
    error_message = "auth_type should be NONE when no policy is supplied"
  }

  assert {
    condition     = aws_vpclattice_service.this.idle_timeout_seconds == 120
    error_message = "Invalid idle timeout"
  }

  assert {
    condition     = jsonencode(aws_vpclattice_service.this.tags) == jsonencode(var.service.tags)
    error_message = "Invalid service tags"
  }

  assert {
    condition     = aws_vpclattice_service_network_service_association.this.service_network_identifier == var.service.vpclattice_service_network_arn
    error_message = "Invalid service network association"
  }

  assert {
    condition     = aws_vpclattice_target_group.this.name == "orders-tg"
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
    condition     = aws_vpclattice_target_group_attachment.this.target[0].id == var.target_alb_arn
    error_message = "Invalid target ALB ARN"
  }

  assert {
    condition     = aws_vpclattice_target_group_attachment.this.target[0].port == 443
    error_message = "Invalid target attachment port"
  }

  assert {
    condition     = aws_vpclattice_listener.this.service_identifier == aws_vpclattice_service.this.id
    error_message = "Listener should reference service"
  }
}

run "vpclattice_service_with_auth_policy" {
  command = plan

  variables {
    policy = {
      Version = "2012-10-17"

      Statement = [
        {
          Effect = "Allow"

          Action = [
            "vpc-lattice-svcs:Invoke"
          ]

          Resource = [
            "*"
          ]

          Principal = {
            AWS = [
              "arn:aws:iam::123456789012:root"
            ]
          }
        }
      ]
    }
  }

  assert {
    condition     = aws_vpclattice_service.this.auth_type == "AWS_IAM"
    error_message = "auth_type should be AWS_IAM when a policy is supplied"
  }

  assert {
    condition     = length(aws_vpclattice_auth_policy.this) == 1
    error_message = "Auth policy should be created"
  }

  assert {
    condition     = aws_vpclattice_auth_policy.this[0].resource_identifier == aws_vpclattice_service.this.arn
    error_message = "Auth policy should target the service ARN"
  }
}

run "vpclattice_service_custom_domain" {
  command = plan

  variables {
    service = {
      name                           = "orders"
      vpclattice_service_network_arn = "arn:aws:vpc-lattice:eu-west-2:123456789012:servicenetwork/sn-1234567890abcdef"

      custom_domain_name = "orders.internal.example.gov.uk"
      certificate_arn    = "arn:aws:acm:eu-west-2:123456789012:certificate/12345678-1234-1234-1234-123456789012"

      tags = {
        Application = "orders"
      }
    }
  }

  assert {
    condition     = aws_vpclattice_service.this.custom_domain_name == "orders.internal.example.gov.uk"
    error_message = "Custom domain not configured correctly"
  }

  assert {
    condition     = aws_vpclattice_service.this.certificate_arn == "arn:aws:acm:eu-west-2:123456789012:certificate/12345678-1234-1234-1234-123456789012"
    error_message = "Certificate ARN not configured correctly"
  }
}