variable "sg_name" {
  type = list(string)
}

variable "vpc_id" {
  type = string
}

variable "ingress_cidr_rules" {
  description = "Ingress rules using CIDR blocks"
  type = list(list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  })))
}

variable "ingress_sg_rules" {
  description = "Ingress rules using security group references"
  type = list(list(object({
    from_port       = number
    to_port         = number
    protocol        = string
    security_groups = list(string)
  })))
}

variable "egress_rules" {
  description = "Egress rules (CIDR only for simplicity)"
  type = list(list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  })))
}
