variable "region" {
  description = "Región de AWS donde se despliega"
  type        = string
  default     = "eu-north-1"
}

variable "proyecto" {
  description = "Prefijo para los nombres: minúsculas, sin espacios"
  type        = string
  default     = "practica-tf"
}

variable "mi_ip" {
  description = "Mi ip publica"
  type        = string
}

variable "tipo_instancia" {
  description = "Tipo de instancia EC2"
  type        = string
  default     = "t3.micro"
}
