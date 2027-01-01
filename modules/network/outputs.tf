output "vpc_id" {
  value = aws_vpc.this.id
}

output "private_subnet_ids" {
  value = aws_subnet.private[*].id

  # Os nós só sobem depois que a saída para a internet existe.
  depends_on = [aws_route_table_association.private]
}
