variable "aws_region" {
  description = "Región de AWS donde se desplegará la infraestructura"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefijo para nombrar los recursos del proyecto"
  type        = string
  default     = "parcial-cloud-601"
}

variable "github_repo_id" {
  description = "Repositorio de GitHub en formato usuario/repositorio (ej. dallybermudez/aws-ecs-parcial)"
  type        = string
}

variable "github_branch" {
  description = "Rama de GitHub que dispara CodePipeline"
  type        = string
  default     = "main"
}

variable "container_name" {
  description = "Nombre del contenedor definido en la Task Definition de ECS"
  type        = string
  default     = "web-app"
}
