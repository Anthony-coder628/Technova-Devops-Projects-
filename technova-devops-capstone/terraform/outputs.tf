output "alb_dns_name" {
  value = module.alb.alb_dns_name
}

output "rds_endpoint" {
  value = module.rds.rds_endpoint
}

output "s3_bucket_name" {
  value = module.s3.bucket_name
}

output "ec2_private_ip" {
  value = module.ec2.private_ip
}