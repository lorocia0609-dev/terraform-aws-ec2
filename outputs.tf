output "instance_public_ips" {
  description = "Public IPs of EC2 instances"
  value       = aws_instance.servers[*].public_ip
}

output "vpc_id" {
  value = aws_vpc.main.id
}
