
output "jenkins_public_ip" {
  description = "Public IP of Jenkins EC2"
  value       = aws_instance.jenkins.public_ip
}

output "jenkins_instance_id" {
  value = aws_instance.jenkins.id
}

output "jenkins_role_arn" {
  value = aws_iam_role.jenkins_role.arn
}

output "vpc_id" {
  value = aws_vpc.trend_vpc.id
}

output "public_subnet_id" {
  value = aws_subnet.trend_public.id
}