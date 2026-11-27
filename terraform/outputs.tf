output "alb_dns_name" {
  description = "DNS publico del Application Load Balancer (apuntar aqui el CNAME en Starship)"
  value       = aws_lb.main.dns_name
}

output "ecr_repository_url" {
  description = "URL del repositorio Amazon ECR"
  value       = aws_ecr_repository.app.repository_url
}

output "codestar_connection_arn" {
  description = "ARN de CodeConnections (autorizar una vez en AWS Developer Tools -> Connections)"
  value       = aws_codestarconnections_connection.github.arn
}

output "codepipeline_name" {
  description = "Nombre del pipeline en AWS CodePipeline"
  value       = aws_codepipeline.app.name
}
