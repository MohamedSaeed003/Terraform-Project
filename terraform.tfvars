vpc_cidr = "10.0.0.0/16"
vpc_name = "my_vpc"
subnet_cidr = ["10.0.0.0/24", "10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
subnet_name = ["subnet-1", "subnet-2", "subnet-3", "subnet-4"]
availability_zone = ["us-east-1a", "us-east-1b", "us-east-1a", "us-east-1b"]
alb_sg_name = ["public_alb_sg", "private_alb_sg"]
alb_sg_ingress_cidr_rules = [
  [{ from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] }],
  [{ from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["10.0.0.0/24", "10.0.1.0/24"] }]
]
alb_sg_ingress_sg_rules = [
    [],
    []
  ]
alb_sg_egress_rules = [
    [{ from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["10.0.0.0/24","10.0.1.0/24"] }],
    [{ from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["10.0.2.0/24","10.0.3.0/24"] }]
  ]
ec2_sg_name = ["public_ec2_sg", "private_ec2_sg", "ssh_sg"]
ec2_sg_ingress_cidr_rules =   [
    [],
    [],
    [{ from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] }]
  ]
ec2_sg_egress_rules = [
    [{ from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }],
    [{ from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }],
    [{ from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["10.0.0.0/24","10.0.1.0/24"] }]
  ]
ec2_instance_name = [ "public_ec2_1", "public_ec2_2", "private_ec2_1", "private_ec2_2" ]
ec2_instance_type = "t3.micro"
associate_public_ip_address = [ true, true, false, false ]
key_name = "public-instnace-key"
public_alb_name = "public-alb"
private_alb_name = "private-alb"