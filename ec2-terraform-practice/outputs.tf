output "instance_name" {
  value = aws_instance.practice[*].tags["name"]
}

output "instance_id" {
  value = aws_instance.practice[*].id
}

output "public_ip" {
  value = aws_instance.practice[*].public_ip
}

output "private_ip" {
  value = aws_instance.practice[*].private_ip
}

output "public_dns" {
  value = aws_instance.practice[*].public_dns
}

output "security_group_id" {
  value = aws_security_group.practice.id
}
