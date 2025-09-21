variable "name" {
  description = "The name of the load balancer"
  type        = string
  
}
variable "internal" {
  description = "Whether the load balancer is internal"
  type        = bool
  default     = false
}
variable "security_group_id" {
  description = "The ID of the security group"
  type        = string
}
variable "subnet_ids" {
  description = "The IDs of the subnets"
  type        = list(string)
}
variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}
variable "target_instance_ids" {
  description = "The IDs of the target instances"
  type        = list(string)
}