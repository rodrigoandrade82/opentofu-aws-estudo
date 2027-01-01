variable "name" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "kubernetes_version" {
  type        = string
  default     = null
  description = "Nulo usa a versão padrão do EKS."
}

variable "public_access_cidrs" {
  type        = list(string)
  default     = []
  description = "IPs liberados no endpoint público. Vazio deixa o endpoint só privado."
}

variable "instance_types" {
  type    = list(string)
  default = ["t3.medium"]
}

variable "node_count" {
  type    = number
  default = 2
}
