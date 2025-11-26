output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.sample_instance.id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.sample_instance.public_ip
}

output "instance_public_dns" {
  description = "Public DNS name of the EC2 instance"
  value       = aws_instance.sample_instance.public_dns
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.sample_bucket.id
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.sample_bucket.arn
}

output "s3_bucket_region" {
  description = "Region of the S3 bucket"
  value       = aws_s3_bucket.sample_bucket.region
}

output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.sample_sg.id
}

output "iam_role_arn" {
  description = "ARN of the IAM role"
  value       = aws_iam_role.ec2_role.arn
}

output "website_url" {
  description = "URL to access the web server"
  value       = "http://${aws_instance.sample_instance.public_dns}"
}

output "ssh_command" {
  description = "SSH command to connect to the instance"
  value       = "ssh -i <your-key.pem> ec2-user@${aws_instance.sample_instance.public_ip}"
}

output "api_key_configured" {
  description = "Whether API key is configured (sensitive value not exposed)"
  value       = var.api_key != "" ? "Yes" : "No"
}

output "api_key_length" {
  description = "Length of API key if configured (sensitive)"
  value       = length(var.api_key)
  sensitive   = true
}
