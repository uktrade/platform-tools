variable "application" {
  type = string
}

variable "environment" {
  type = string
}

variable "env_config" {
  type = any
}

# TODO - This can only be removed once there are no more scheduled jobs deployed from GHA workflows in -deploy repositories.
variable "scheduled_job_image_tag" {
  type        = string
  default     = null
  description = "DEPRECATED - use var.scheduled_job_image_digest instead. Image tag to deploy. Only for scheduled jobs."
}

variable "scheduled_job_image_digest" {
  type        = string
  default     = null
  description = "Image digest to deploy. Only for scheduled jobs."

  validation {
    condition = (
      var.service_config.type == "Scheduled Job"
      ? (var.scheduled_job_image_digest == null) != (var.scheduled_job_image_tag == null)
      : var.scheduled_job_image_digest == null && var.scheduled_job_image_tag == null
    )
    error_message = "Scheduled jobs require passing var.scheduled_job_image_digest or var.scheduled_job_image_tag (deprecated). For example: terraform apply -var='scheduled_job_image_digest=sha256:<digest>'"
  }

  validation {
    condition     = var.scheduled_job_image_digest == null || can(regex("^sha256:[a-f0-9]{64}$", var.scheduled_job_image_digest))
    error_message = "scheduled_job_image_digest must be 'sha256:' followed by 64 lowercase hex characters."
  }
}

variable "platform_extensions" {
  type = any
}

variable "custom_iam_policy_json" {
  type        = string
  default     = null
  description = "Optional custom IAM policy JSON to attach to the ECS task role"

  validation {
    condition     = var.custom_iam_policy_json == null ? true : length(var.custom_iam_policy_json) <= 6144
    error_message = "The length of the custom IAM policy exceeds the 6144 character limit for IAM managed policies."
  }
}

variable "service_config" {
  type = object({
    name = string
    type = string

    http = optional(object({
      alias                = list(string)
      stickiness           = optional(bool)
      path                 = string
      target_container     = string
      deregistration_delay = optional(number)
      healthcheck = optional(object({
        path                = optional(string)
        port                = optional(number)
        success_codes       = optional(string)
        healthy_threshold   = optional(number)
        unhealthy_threshold = optional(number)
        interval            = optional(number)
        timeout             = optional(number)
        grace_period        = optional(number)
      }))
    }))

    sidecars = optional(map(object({
      port      = number
      image     = string
      essential = optional(bool)
      variables = optional(map(string))
      secrets   = optional(map(string))
      healthcheck = optional(object({
        command      = list(string)
        interval     = optional(number)
        retries      = optional(number)
        timeout      = optional(number)
        start_period = optional(number)
      }))
    })))

    image = object({
      location   = string
      port       = optional(number)
      depends_on = optional(map(string))
      healthcheck = optional(object({
        command      = list(string)
        interval     = optional(number)
        retries      = optional(number)
        timeout      = optional(number)
        start_period = optional(number)
      }))
    })
    platform   = optional(string)
    cpu        = number
    memory     = number
    count      = optional(any) # Can be an integer or a map due to Copilot. See Copilot docs: https://aws.github.io/copilot-cli/docs/manifest/lb-web-service/#count
    exec       = optional(bool)
    entrypoint = optional(list(string))
    essential  = optional(bool)

    schedule = optional(string)
    retries  = optional(number)
    timeout  = optional(number)

    network = optional(object({
      connect = optional(bool)
      vpc = optional(object({
        placement = optional(string)
      }))
    }))

    storage = optional(object({
      readonly_fs          = optional(bool)
      writable_directories = optional(list(string))
      ephemeral            = optional(number)
    }))

    variables = optional(map(any))
    secrets   = optional(map(string))
  })

  validation {
    condition     = (can(tonumber(var.service_config.count)) || (can(var.service_config.count.range)))
    error_message = "service_config.count must be either a number, or a map with the correct autoscaling properties defined."
  }
}
