output "https_security_group_id" {
  value = aws_security_group.alb-security-group["https"].id
}

output "internal_security_group_id" {
  value = aws_security_group.internal_alb.id
}