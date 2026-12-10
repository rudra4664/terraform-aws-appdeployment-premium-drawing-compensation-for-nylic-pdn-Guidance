variable "appid" {
  description = "Application ID governance tag. Must begin with APP-."
  type        = string
}

variable "env" {
  description = "Environment (dev, qa, stage, prod or test)."
  type        = string
}

variable "green_instances" {
  description = "Green (OS-upgraded) instances to build by environment."

  type = map(map(object({
    availability_zone   = string
    name                = string
    instance_type       = string
    monitoring          = bool
    root_volume_size    = number
    root_volume_type    = string
    security_groups     = list(string)
    strategic_ami_build = string
    strategic_os_type   = string
    private_ip          = optional(string)

    additional_volumes = map(object({
      device_name = string
      size        = number
      type        = string
      snapshot_id = optional(string)
    }))
  })))
}

variable "instance_profile_name" {
  description = "Name of the instance profile, provided by the global module."
  type        = string
}

variable "lob" {
  description = "Line of Business."
  type        = string
}

variable "tags" {
  description = "Application-specific tags merged on top of mandatory governance tags."
  type        = map(string)
}

variable "security_group_name_prefixes" {
  description = "Security group name prefixes by environment."
  type        = map(map(string))
}

variable "tf_org" {
  description = "Terraform Cloud organization."
  type        = string
  const       = true
}
