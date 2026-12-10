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

  default = {
    dev   = {}
    stage = {}

    qa = {
      securityc4e_qa_guidance_safe_node_i_1 = {
        availability_zone   = "us-east-1a"
        name                = "guidance-safe-node-i-1-green"
        instance_type       = "r6i.2xlarge"
        monitoring          = false
        root_volume_size    = 250
        root_volume_type    = "gp3"
        security_groups     = ["cyberark_instance_access", "vpc_access"]
        strategic_ami_build = "PROD"
        strategic_os_type   = "NYL Microsoft Windows Server 2025"

        additional_volumes = {
          sdf = {
            device_name = "/dev/sdf"
            size        = 4096
            type        = "gp3"
            snapshot_id = "snap-0d4878e0b6656a2d9"
          }
        }
      }

      securityc4e_qa_guidance_safe_node_i_2 = {
        availability_zone   = "us-east-1b"
        name                = "guidance-safe-node-i-2-green"
        instance_type       = "r6i.2xlarge"
        monitoring          = false
        root_volume_size    = 250
        root_volume_type    = "gp3"
        security_groups     = ["cyberark_instance_access", "vpc_access"]
        strategic_ami_build = "PROD"
        strategic_os_type   = "NYL Microsoft Windows Server 2025"

        additional_volumes = {
          sdf = {
            device_name = "/dev/sdf"
            size        = 4096
            type        = "gp3"
            snapshot_id = "snap-04846067c09d4b2c0"
          }
        }
      }
    }

    prod = {
      securityc4e_prod_guidance_safe_node_i_1 = {
        availability_zone   = "us-east-1b"
        name                = "guidance-safe-node-i-1-green"
        instance_type       = "r6i.2xlarge"
        monitoring          = false
        root_volume_size    = 250
        root_volume_type    = "gp3"
        security_groups     = ["cyberark_instance_access", "guidance_safe_instance_access", "vpc_access"]
        strategic_ami_build = "PROD"
        strategic_os_type   = "NYL Microsoft Windows Server 2025"

        additional_volumes = {
          sdf = {
            device_name = "/dev/sdf"
            size        = 4096
            type        = "gp3"
            snapshot_id = "snap-03bfa2eac50e446db"
          }
        }
      }

      securityc4e_prod_guidance_safe_node_i_2 = {
        availability_zone   = "us-east-1a"
        name                = "guidance-safe-node-i-2-green"
        instance_type       = "r6i.2xlarge"
        monitoring          = false
        root_volume_size    = 250
        root_volume_type    = "gp3"
        security_groups     = ["cyberark_instance_access", "guidance_safe_instance_access", "vpc_access"]
        strategic_ami_build = "PROD"
        strategic_os_type   = "NYL Microsoft Windows Server 2025"

        additional_volumes = {
          sdf = {
            device_name = "/dev/sdf"
            size        = 4096
            type        = "gp3"
            snapshot_id = "snap-0bd33d577c0ca13d6"
          }
        }
      }
    }
  }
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

  default = {
    dev   = {}
    stage = {}

    qa = {
      cyberark_instance_access = "cyberark-instance-access-sg-tf-"
      vpc_access               = "vpc-access-sg-tf-"
    }

    prod = {
      cyberark_instance_access      = "cyberark-instance-access-sg-tf-"
      guidance_safe_instance_access = "guidance-safe-instance-access-sg-tf-"
      vpc_access                    = "vpc-access-sg-tf-"
    }
  }
}

variable "tf_org" {
  description = "Terraform Cloud organization."
  type        = string
  const       = true
  default     = "NYL-PROD"
}
