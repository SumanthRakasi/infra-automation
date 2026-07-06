output "state_bucket_name" {
  description = "S3 bucket holding Terraform remote state — plug this into terraform/backend.tf"
  value       = aws_s3_bucket.terraform_state.bucket
}

output "lock_table_name" {
  description = "DynamoDB table used for state locking — plug this into terraform/backend.tf"
  value       = aws_dynamodb_table.terraform_locks.name
}
