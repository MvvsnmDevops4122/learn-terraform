# ==================================================
# Locals
# ==================================================

# locals {
#   instance_type = "t3.small"
#   Name          = "${var.project}-${var.environment}"

#   ec2_tags = {
#     Name = local.Name
#   }
# }


# ==================================================
# Locals with Functions
# ==================================================

locals {
  # EC2 instance type
  instance_type = "t3.small"

  # Combine project and environment names
  Name = "${var.project}-${var.environment}"

  # Define common tags for EC2 resources
  common_tags = {
    Project     = var.project
    Terraform   = "true"
    Environment = var.environment
  }

  # Merge common tags with the EC2 Name tag
  ec2_tags = merge(
    local.common_tags,
    {
      Name = "${local.Name}-local-demo"
    }
  )
}