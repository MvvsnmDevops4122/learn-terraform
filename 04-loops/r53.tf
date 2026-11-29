
# Create Route 53 records for all RoboShop components
resource "aws_route53_record" "roboshop" {
  count   = 10
  zone_id = var.zone_id

  # Create DNS names using each component name
  name = "${var.instances[count.index]}.${var.domain_name}"

  type = "A"
  ttl  = 1

# Get the corresponding EC2 instance's private IP from the roboshop resource collection
records = [aws_instance.roboshop[count.index].private_ip]

  allow_overwrite = true
}

# Create the root domain DNS record for the frontend
resource "aws_route53_record" "frontend" {
  # Create one record if frontend exists in the instances list
  count   = contains(var.instances, "frontend") ? 1 : 0
  zone_id = var.zone_id

  name = var.domain_name
  type = "A"
  ttl  = 1

  # Find the frontend index and get its EC2 public IP
  records = [
    aws_instance.roboshop[index(var.instances, "frontend")].public_ip
  ]

  allow_overwrite = true
}
