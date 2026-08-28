resource "aws_instance" "web01" {
  ami                         = var.AMI_ID
  instance_type               = var.INSTANCE_TYPE
  subnet_id                   = aws_subnet.subnet-priv-1.id
  key_name                    = var.KEY_NAME
  vpc_security_group_ids      = [aws_security_group.sg-web01.id]
  availability_zone           = var.ZONE1
  associate_public_ip_address = false
  depends_on                  = [aws_nat_gateway.nat-gw]

  user_data = <<-EOT
    #!/bin/bash
              apt-get update -y
              apt-get install -y nginx
              systemctl enable nginx
              systemctl start nginx
              echo "<h1>Deployed via Terraform(web01)!</h1>" > /var/www/html/index.html
  EOT

  tags = {
    Name = "Web01"
  }
}

resource "aws_instance" "web02" {
  ami                         = var.AMI_ID
  instance_type               = var.INSTANCE_TYPE
  subnet_id                   = aws_subnet.subnet-priv-2.id
  key_name                    = var.KEY_NAME
  vpc_security_group_ids      = [aws_security_group.sg-web02.id]
  availability_zone           = var.ZONE2
  associate_public_ip_address = false
  depends_on                  = [aws_nat_gateway.nat-gw]


  user_data = <<-EOT
    #!/bin/bash
              apt-get update -y
              apt-get install -y nginx
              systemctl enable nginx
              systemctl start nginx
              echo "<h1>Deployed via Terraform(web02)!</h1>" > /var/www/html/index.html
  EOT

  tags = {
    Name = "Web02"
  }
}
