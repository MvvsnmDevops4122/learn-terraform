resource "aws_security_group" "dynamic" {
  name        = "dynamic-sg"
  description = "Security group using dynamic ingress rules"

  # Create ingress rules dynamically using the ingress_rules map
  dynamic "ingress" {
    for_each = var.ingress_rules # Loop through each item in the map

    content {  # Defines what each generated ingress block should contain
      from_port   = ingress.value.port        # Starting port number
      to_port     = ingress.value.port        # Ending port number
      protocol    = "tcp"                      # Allow TCP traffic
      cidr_blocks = ingress.value.cidr_blocks # Allowed source IP ranges
    }
  }
}

# Dynamically creates ingress blocks
# Takes each map item one by one
# Accesses the current item's values
# Generates an ingress block for each map item