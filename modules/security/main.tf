resource "aws_security_group" "sg" {
  count  = length(var.sg_name)
  name   = var.sg_name[count.index]
  vpc_id = var.vpc_id

  # CIDR-based ingress
  dynamic "ingress" {
    for_each = var.ingress_cidr_rules[count.index]
    content {
      from_port   = ingress.value.from_port
      to_port     = ingress.value.to_port
      protocol    = ingress.value.protocol
      cidr_blocks = ingress.value.cidr_blocks
    }
  }

  # SG-based ingress
  dynamic "ingress" {
    for_each = var.ingress_sg_rules[count.index]
    content {
      from_port       = ingress.value.from_port
      to_port         = ingress.value.to_port
      protocol        = ingress.value.protocol
      security_groups = ingress.value.security_groups
    }
  }

  # Egress
  dynamic "egress" {
    for_each = var.egress_rules[count.index]
    content {
      from_port   = egress.value.from_port
      to_port     = egress.value.to_port
      protocol    = egress.value.protocol
      cidr_blocks = egress.value.cidr_blocks
    }
  }
}

# resource "aws_security_group" "public_ec2_sg" {
#   name   = var.sg_name[1]
#   vpc_id = module.vpc.vpc_id

#   ingress {
#     from_port       = 80
#     to_port         = 80
#     protocol        = "tcp"
#     security_groups = [aws_security_group.public_alb_sg.id]
#   }

#   egress {
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
# }

# resource "aws_security_group" "private_alb_sg" {
#   name   = var.sg_name[2]
#   vpc_id = module.vpc.vpc_id

#   ingress {
#     from_port       = 80
#     to_port         = 80
#     protocol        = "tcp"
#     security_groups = [aws_security_group.public_ec2_sg.id]
#   }

#   egress {
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
# }

# resource "aws_security_group" "private_ec2_sg" {
#   name   = var.sg_name[3]
#   vpc_id = module.vpc.vpc_id

#   ingress {
#     from_port       = 80
#     to_port         = 80
#     protocol        = "tcp"
#     security_groups = [aws_security_group.private_alb_sg.id]
#   }

#   egress {
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"] 
#   }
# }

