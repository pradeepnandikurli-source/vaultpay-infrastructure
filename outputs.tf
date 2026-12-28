output "ecr_repository_url" {
  description = "URL of the ECR repo holding the Vaultpay contanier image"
  value       = aws_ecr_repository.vaultpay.repository_url
}

output "runtime_bucket_name" {
  description = "Name of the S3 bucket holding vaultpay runtime data"
  value       = aws_s3_bucket.runtime.id
}

output "alb_dns_name" {
  description = "Public DNS name of the application load balancer, curl or browse this once APP-05 wire in the EC2 target"
  value       = aws_alb.app.dns_name
}