resource "aws_ecr_repository" "my-llama" {
  name                 = "my-llama"
  image_tag_mutability = "MUTABLE"
  force_delete         = true
}

variable "source_image" {
  description = "Docker Hub image to copy to ECR, e.g. user/repo:tag"
  type        = string
}

output "ecr_push_cmds" {
  description = "Commands to copy the image from Docker Hub to ECR."
  value       = <<-EOT
    aws ecr get-login-password --region ${local.region} --profile genai-eks | docker login --username AWS --password-stdin ${aws_ecr_repository.my-llama.repository_url}
    docker buildx imagetools create --tag ${aws_ecr_repository.my-llama.repository_url}:latest ${var.source_image}
  EOT
}