resource "aws_security_group" "web" {
  name        = "${var.proyecto}-sg-web"
  description = "HTTP desde Internet y SSH desde mi IP"
  vpc_id      = aws_vpc.principal.id
}

resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.web.id
  description       = "HTTP desde cualquier origen"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 80
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.web.id
  description       = "SSH solo desde mi IP"
  cidr_ipv4         = var.mi_ip
  ip_protocol       = "tcp"
  from_port         = 22
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "todo" {
  security_group_id = aws_security_group.web.id
  description       = "Todo el trafico de salida"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
