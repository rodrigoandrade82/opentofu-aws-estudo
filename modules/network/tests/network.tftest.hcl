# Sem AWS: o provider é simulado.
mock_provider "aws" {}

variables {
  name = "teste"
  azs  = ["us-east-1a", "us-east-1b"]
}

run "uma_subnet_de_cada_tipo_por_zona" {
  command = plan

  assert {
    condition     = length(aws_subnet.public) == 2 && length(aws_subnet.private) == 2
    error_message = "Esperado 1 subnet pública e 1 privada por zona."
  }

  assert {
    condition     = aws_subnet.public[0].cidr_block == "10.0.0.0/20" && aws_subnet.private[0].cidr_block == "10.0.128.0/20"
    error_message = "Faixas de IP fora do esperado."
  }
}

run "recusa_uma_so_zona" {
  command = plan

  variables {
    azs = ["us-east-1a"]
  }

  expect_failures = [var.azs]
}
