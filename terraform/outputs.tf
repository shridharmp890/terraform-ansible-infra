output "instance_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.devops_server.public_ip
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.devops_bucket.bucket
}

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.devops_vpc.id
}
