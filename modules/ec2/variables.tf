variable "instance_name" {
  description = "The name of the instance"
  type        = list(string)
}
variable "instance_type" {
  description = "The type of the instance"
  type        = string
}
variable "subnet_id" {
  description = "The ID of the subnet"
  type        = list(string)
}
variable "sg_ids" {
  description = "The IDs of the security groups"
  type        = list(list(string))
}
variable "availability_zone" {
  description = "The availability zone for the instance"
  type        = list(string)
  
}
variable "key_name" {
  description = "The name of the key pair"
  type        = string
}
variable "associate_public_ip_address" {
  description = "Whether to associate a public IP address"
  type        = list(bool)
}
variable "user_data" {
  description = "The user data to provide when launching the instance"
  type        = list(string)
  default     = ["", "", "", ""]
  
}