output "vpc_id" {
  description = "Created VPC ID"
  value       = aws_vpc.my-vpc.id
}

output "public_subnet_ids" {
  description = "Created public subnet IDs"
  value       = [for subnet in aws_subnet.public-subnet : subnet.id]
}

output "private_subnet_ids" {
  description = "Created private subnet IDs"
  value       = [for subnet in aws_subnet.private-subnet : subnet.id]
}

output "alb_dns_name" {
  description = "DNS name of the created ALB"
  value       = aws_alb.app-alb.dns_name
}

output "asg_name" {
  description = "Name of the created Auto Scaling Group"
  value       = aws_autoscaling_group.app-asg.name
}