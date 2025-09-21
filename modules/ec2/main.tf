data "aws_ami" "amazonen_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-6.1-x86_64"]
  }
  
}
resource "aws_instance" "my_ec2" {
  count         = length(var.instance_name)
  ami           = data.aws_ami.amazonen_linux.id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id[count.index]
  vpc_security_group_ids = var.sg_ids[count.index]
  key_name      = var.key_name
  associate_public_ip_address = var.associate_public_ip_address[count.index]
  availability_zone = var.availability_zone[count.index]
  user_data = var.user_data[count.index]
  tags = {
    Name = var.instance_name[count.index]
  }
}