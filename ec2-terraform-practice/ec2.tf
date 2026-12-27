data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "practice" {
  name        = "terraform-practice-ec2-sg"
  description = "Security group for Terraform practice"
  vpc_id      = data.aws_vpc.default.id

  tags = {
    name = "terraform-practice-ec2-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.practice.id
  cidr_ipv4         = var.ssh_cidr
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "web" {
  for_each = toset(["80", "443", "8080"])

  security_group_id = aws_security_group.practice.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = tonumber(each.value)
  to_port           = tonumber(each.value)
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "all" {
  security_group_id = aws_security_group.practice.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

moved {
  from = aws_instance.practice
  to   = aws_instance.practice[0]
}

resource "aws_instance" "practice" {
  count                       = var.instance_count
  ami                         = var.ami
  instance_type               = var.instance_type
  key_name                    = var.key_name
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.practice.id]

  root_block_device {
    volume_size           = var.volume_size
    volume_type           = var.volume_type
    encrypted             = true
    delete_on_termination = true
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tags = {
    name    = var.instance_count == 1 ? var.instance_name : "${var.instance_name}-${count.index + 1}"
    purpose = "learning"
  }
}
