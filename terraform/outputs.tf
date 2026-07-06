output "vpc_id" {
  value = module.networking.vpc_id
}

output "app_server_public_ips" {
  value = module.compute.public_ips
}

output "db_endpoint" {
  value = module.database.db_endpoint
}

output "app_bucket_name" {
  value = module.storage.bucket_name
}

output "sns_topic_arn" {
  value = module.monitoring.sns_topic_arn
}
