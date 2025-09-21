variable "cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
}
variable "vpc_name" {
  description = "The name of the VPC"
  type        = string
}
variable "subnet_cidr" {
  description = "The CIDR block for the subnet"
  type        = list(string)
}
variable "subnet_name" {
  description = "The name of the subnet"
  type        = list(string)
}
variable "availability_zone" {
  description = "The availability zone for the subnet"
  type        = list(string)
}