output "instance_ids" {
  description = "The IDs of the EC2 instances"
  value       = aws_instance.my_ec2[*].id
  
}
output "instance_public_ips" {
  description = "The public IPs of the EC2 instances"
  value       = aws_instance.my_ec2[*].public_ip
}
output "instance_private_ips" {
  description = "The private IPs of the EC2 instances"
  value       = aws_instance.my_ec2[*].private_ip
}