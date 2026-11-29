
# ==================================================
# 1. Create Route 53 Records for All RoboShop Components
# ==================================================

resource "aws_route53_record" "roboshop" {

  for_each = aws_instance.roboshop
  # Use the EC2 instance resource collection as the loop

  zone_id = var.zone_id

  # Create DNS names using each component name
  name = "${each.key}.${var.domain_name}"

  type = "A"
  ttl  = 1

  # Get the corresponding EC2 instance's private IP
  records = [each.value.private_ip]

  allow_overwrite = true
}


# ==================================================
# 2. Create Root Domain DNS Record for Frontend
# ==================================================

resource "aws_route53_record" "frontend" {

  # Create one record only if frontend exists in the instances map
  count = contains(keys(var.instances), "frontend") ? 1 : 0

  zone_id = var.zone_id

  name = var.domain_name
  type = "A"
  ttl  = 1

  # Get the frontend EC2 instance's public IP using lookup()
  records = [
    lookup(aws_instance.roboshop, "frontend").public_ip
  ]

  allow_overwrite = true
}
