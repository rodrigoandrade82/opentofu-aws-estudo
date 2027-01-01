variable "name" {
  type        = string
  description = "Prefixo dos recursos."
}

variable "cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "azs" {
  type        = list(string)
  description = "Zonas de disponibilidade (mínimo 2, exigido pelo EKS)."

  validation {
    condition     = length(var.azs) >= 2
    error_message = "Informe pelo menos 2 zonas."
  }
}
