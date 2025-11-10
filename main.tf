provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "apache_server" {
  ami                         = var.centos_ami_id
  instance_type               = var.instance_type
  key_name                    = var.key_pair
  subnet_id                   = var.public_subnet
  associate_public_ip_address = true
  vpc_security_group_ids      = var.security_group
  user_data                   = file("${path.module}/setup.sh")

  tags = {
    Name        = "Apache-CentOS-Server"
    Environment = "Production"
    Project     = "Terraform-Apache"
  }
}
