resource "aws_instance" "web01" {
  ami           = var.AMI_ID
  instance_type = var.INSTANCE_TYPE
  subnet_id     = aws_subnet.subnet-priv-1.id
  key_name      = var.KEY_NAME
  security_groups = [aws_security_group.sg-web01.name]
  availability_zone = var.ZONE1

  user_data = <<-EOT
    #!/bin/bash
              apt-get update -y
              apt-get install -y nginx
              systemctl enable nginx
              systemctl start nginx
              echo "<h1>Deployed via Terraform!</h1>" > /var/www/html/index.html
  EOT

  tags = {
    Name = "Project"
  }
}

resource "aws_instance" "web02" {
  ami           = var.AMI_ID
  instance_type = var.INSTANCE_TYPE
  subnet_id     = aws_subnet.subnet-priv-2.id
  key_name      = var.KEY_NAME
  security_groups = [aws_security_group.sg-web02.name]
  availability_zone = var.ZONE2

  user_data = <<-EOT
    #!/bin/bash
              apt-get update -y
              apt-get install -y nginx
              systemctl enable nginx
              systemctl start nginx
              echo "<h1>Deployed via Terraform!</h1>" > /var/www/html/index.html
  EOT

  tags = {
    Name = "Project"
  }
}