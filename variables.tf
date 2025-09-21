variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}
variable "vpc_name" {
  description = "The name of the VPC"
  type        = string
}
variable "subnet_cidr" {
  description = "List of CIDR blocks for the subnets"
  type        = list(string)
}
variable "subnet_name" {
  description = "List of names for the subnets"
  type        = list(string)
}
variable "availability_zone" {
  description = "List of availability zones for the subnets"
  type        = list(string)
}
variable "alb_sg_name" {
  description = "List of names for the ALB security groups"
  type        = list(string) 
}
variable "alb_sg_ingress_cidr_rules" {
  description = "List of ingress CIDR rules for the ALB security groups"
  type        = list(list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  })))
}
variable "alb_sg_ingress_sg_rules" {
  description = "List of ingress security group rules for the ALB security groups"
  type        = list(list(object({
    from_port       = number
    to_port         = number
    protocol        = string
    security_groups = list(string)
  })))
}
variable "alb_sg_egress_rules" {
  description = "List of egress rules for the ALB security groups"
  type        = list(list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  })))
}
variable "ec2_sg_name" {
  description = "List of names for the EC2 security groups"
  type        = list(string)
}
variable "ec2_sg_ingress_cidr_rules" {
  description = "List of ingress CIDR rules for the EC2 security groups"
  type        = list(list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  })))
}
variable "ec2_sg_egress_rules" {
  description = "List of egress rules for the EC2 security groups"
  type        = list(list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  })))
}
variable "ec2_instance_name" {
  description = "List of names for the EC2 instances"
  type        = list(string) 
}
variable "ec2_instance_type" {
  description = "The instance type for the EC2 instances"
  type        = string
}
variable "associate_public_ip_address" {
  description = "List indicating whether to associate a public IP address with each EC2 instance"
  type        = list(bool) 
}
variable "key_name" {
  description = "The name of the key pair for SSH access to the EC2 instances"
  type        = string
  
}
variable "public_alb_name" {
  description = "The name of the Application Load Balancer"
  type        = string
}
variable "private_alb_name" {
  description = "The name of the private Application Load Balancer"
  type        = string
}  