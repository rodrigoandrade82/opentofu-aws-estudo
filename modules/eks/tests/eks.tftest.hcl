# Sem AWS: o provider é simulado.
mock_provider "aws" {
  mock_data "aws_iam_policy_document" {
    defaults = {
      json = "{}"
    }
  }

  mock_resource "aws_iam_role" {
    defaults = {
      arn = "arn:aws:iam::123456789012:role/teste"
    }
  }
}

variables {
  name       = "teste"
  subnet_ids = ["subnet-aaa", "subnet-bbb"]
}

run "sem_ips_endpoint_publico_desligado" {
  command = plan

  assert {
    condition     = aws_eks_cluster.this.vpc_config[0].endpoint_public_access == false
    error_message = "O endpoint público deveria estar desligado."
  }
}