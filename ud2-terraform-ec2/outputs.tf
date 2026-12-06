output "ip_publica" {
  description = "IP publica de la instancia"
  value       = aws_instance.web.public_ip
}

output "url" {
  description = "Direccion del servidor"
  value       = "http://${aws_instance.web.public_ip}"
}
