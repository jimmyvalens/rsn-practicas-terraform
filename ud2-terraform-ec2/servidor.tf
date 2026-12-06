resource "aws_instance" "web" {
  ami                         = data.aws_ami.al2023.id
  instance_type               = var.tipo_instancia
  subnet_id                   = aws_subnet.publica.id
  vpc_security_group_ids      = [aws_security_group.web.id]
  key_name                    = "practica-terraform-ec2"
  user_data_replace_on_change = true

  user_data = <<-EOF
  #!/bin/bash
  dnf install -y httpd
  systemctl enable --now httpd
  echo "<h1>Este es el nuevo texto de la web</h1>">/var/www/html/index.html
  EOF
  tags      = { Name = "${var.proyecto}-web" }
}
