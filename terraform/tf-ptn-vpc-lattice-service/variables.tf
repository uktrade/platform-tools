variable "service" {
  description = "VPC Lattice service configuration"

  type = object({
    name                           = string
    vpclattice_service_network_arn = string
    custom_domain_name             = optional(string)
    certificate_arn                = optional(string)
    idle_timeout_seconds           = optional(number, 60)
    tags                           = optional(map(string), {})
  })

  validation {
    condition = (
      var.service.idle_timeout_seconds >= 60 &&
      var.service.idle_timeout_seconds <= 600
    )

    error_message = "idle_timeout_seconds must be between 60 and 600."
  }

  validation {
    condition = (
      try(var.service.custom_domain_name, null) == null ||
      try(var.service.certificate_arn, null) != null
    )

    error_message = "certificate_arn must be provided when custom_domain_name is specified."
  }
}

variable "policy" {
  description = "Optional VPC Lattice service auth policy"

  type = object({
    Version = string

    Statement = list(object({
      Effect    = string
      Action    = list(string)
      Resource  = list(string)
      Principal = optional(any)
      Condition = optional(any)
    }))
  })

  default = null
}

variable "target_alb_protocol" {
  description = "The protocol for the target Application Load Balancer (ALB) in the target group. Valid values are 'HTTP' or 'HTTPS'."
  type        = string
}

variable "target_alb_port" {
  description = "The port for the target Application Load Balancer (ALB) in the target group"
  type        = number
}

variable "target_alb_arn" {
  description = "The ARN of the target Application Load Balancer (ALB) to attach to the target group"
  type        = string
}