# opentofu-aws-estudo

Projeto de estudo de OpenTofu na AWS: state no S3, rede (VPC) e cluster EKS em módulos simples.

## Estrutura

| Pasta | Conteúdo |
| --- | --- |
| `bootstrap/` | Bucket S3 do state (roda uma vez, com state local) |
| `modules/network/` | VPC, subnets públicas e privadas, NAT, e testes com provider simulado |
| `modules/eks/` | Cluster EKS e node group |
| `live/dev/` | Ambiente que junta os módulos |

## Validar sem conta AWS

Requer OpenTofu 1.11 ou superior.

```bash
tofu fmt -check -recursive
tofu -chdir=live/dev init -backend=false
tofu -chdir=live/dev validate
tofu -chdir=modules/network init -backend=false
tofu -chdir=modules/network test
```

## Aplicar em uma conta AWS

> **Custo:** EKS, NAT Gateway e instâncias são cobrados por hora. Destrua ao terminar.

O código ainda não foi aplicado em uma conta real.

```bash
tofu -chdir=bootstrap init
tofu -chdir=bootstrap apply -var=bucket_name=SEU-BUCKET-DE-STATE
cp live/dev/backend.hcl.example live/dev/backend.hcl   # informe o bucket
tofu -chdir=live/dev init -backend-config=backend.hcl
tofu -chdir=live/dev plan -out=tfplan
tofu -chdir=live/dev apply tfplan
```

O endpoint do cluster é privado por padrão. Para acessar da sua máquina, informe o seu IP:
`-var='public_access_cidrs=["SEU.IP/32"]'`.

Para remover o ambiente: `tofu -chdir=live/dev destroy`.
