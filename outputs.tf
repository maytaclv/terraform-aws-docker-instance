output "instance_public_ip" {
  value = aws_instance.tfmyec2[*].public_ip
}

output "instance_id" {
  value = aws_instance.tfmyec2[*].id
}

output "sec_gr_id" {
  value = aws_security_group.tf_sec_gr.id
}
