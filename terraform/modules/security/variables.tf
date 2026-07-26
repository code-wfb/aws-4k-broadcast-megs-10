variable "vpc_id" {
  type        = string
  description = "ID da VPC principal"
}

variable "vpc_cidr" {
  type        = string
  description = "Bloco CIDR da VPC"
}

variable "allowed_obvan_ips" {
  type        = list(string)
  description = "Lista de IPs/CIDRs permitidos para ingestão OB-VAN"
  default     = ["0.0.0.0/0"]
}

variable "default_tags" {
  type        = map(string)
  description = "Tags padrão para os recursos do módulo de segurança"
  default     = {}
}