provider "aws" {
  shared_config_files      = ["conf"]
  shared_credentials_files = ["creds"]
}
terraform {
    backend "s3" {
        bucket         = "my-terraform-state-bucket-lab3-001"
        key            = "terraform.tfstate"
        region         = "us-east-1"
        use_lockfile   = true
        encrypt        = true
    }
}

module "vpc" {
  source            = "./modules/vpc"
  cidr_block        = var.vpc_cidr
  vpc_name          = var.vpc_name
  subnet_cidr       = var.subnet_cidr
  subnet_name       = var.subnet_name
  availability_zone = var.availability_zone

}
module "alb_security" {
  source = "./modules/security"

  sg_name = var.alb_sg_name
  vpc_id  = module.vpc.vpc_id

  ingress_cidr_rules = var.alb_sg_ingress_cidr_rules

  ingress_sg_rules = var.alb_sg_ingress_sg_rules

  egress_rules = var.alb_sg_egress_rules
}
module "ec2_security" {
  source = "./modules/security"

  sg_name = var.ec2_sg_name
  vpc_id  = module.vpc.vpc_id

  ingress_cidr_rules = var.ec2_sg_ingress_cidr_rules

  ingress_sg_rules = [
    [{ from_port = 80, to_port = 80, protocol = "tcp", security_groups = [module.alb_security.sg_ids[0]] }],
    [{ from_port = 80, to_port = 80, protocol = "tcp", security_groups = [module.alb_security.sg_ids[1]] }],
    []
  ]

  egress_rules = var.ec2_sg_egress_rules
}

module "ec2" {
  source                      = "./modules/ec2"
  instance_name               = var.ec2_instance_name
  instance_type               = var.ec2_instance_type
  subnet_id                   = module.vpc.subnet_ids
  sg_ids = [
    [module.ec2_security.sg_ids[0], module.ec2_security.sg_ids[2]], # public ec2 1 public_sg and ssh_sg
    [module.ec2_security.sg_ids[0], module.ec2_security.sg_ids[2]], # public ec2 2 public_sg and ssh_sg
    [module.ec2_security.sg_ids[1]], # private ec2 1
    [module.ec2_security.sg_ids[1]]  # private ec2 2
  ]
  availability_zone           = var.availability_zone
  associate_public_ip_address = var.associate_public_ip_address
  key_name                    = var.key_name
  user_data                   = [ "", "", file("user_data.sh"), file("user_data.sh") ]
}
module "public_alb" {
  source              = "./modules/alb"
  name                = var.public_alb_name
  internal            = false
  subnet_ids          = slice(module.vpc.subnet_ids, 0, 2)
  security_group_id   = module.alb_security.sg_ids[0]
  target_instance_ids = slice(module.ec2.instance_ids, 0, 2)
  vpc_id              = module.vpc.vpc_id
}

module "private_alb" {
  source              = "./modules/alb"
  name                = var.private_alb_name
  internal            = true
  subnet_ids          = slice(module.vpc.subnet_ids, 2, 4)
  security_group_id   = module.alb_security.sg_ids[1]
  target_instance_ids = slice(module.ec2.instance_ids, 2, 4)
  vpc_id              = module.vpc.vpc_id
}
resource "null_resource" "print_ips" {
  provisioner "local-exec" {
    command = <<EOT
      echo "Public IPs:" > ec2_ips.txt
      echo '${join("\n", module.ec2.instance_public_ips)}' >> ec2_ips.txt
      echo "" >> ec2_ips.txt
      echo "Private IPs:" >> ec2_ips.txt
      echo '${join("\n", module.ec2.instance_private_ips)}' >> ec2_ips.txt
    EOT
  }
}
resource "null_resource" "nginx_proxy" {
  count = 2

  provisioner "remote-exec" {
    inline = [
      "sudo dnf update -y",
      "sudo dnf install nginx -y",
      "echo 'server {",
      "  listen 80;",
      "  location / {",
      "    proxy_pass http://${module.private_alb.alb_dns};",
      "    proxy_set_header Host $host;",
      "    proxy_set_header X-Real-IP $remote_addr;",
      "    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;",
      "  }",
      "}' | sudo tee /etc/nginx/conf.d/reverse-proxy.conf",
      "sudo systemctl enable nginx",
      "sudo systemctl restart nginx"
    ]

    connection {
      type        = "ssh"
      user        = "ec2-user"
      private_key = file("~/Downloads/public-instnace-key.pem")
      host        = module.ec2.instance_public_ips[count.index]
    }
  }
}