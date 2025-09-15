data "aws_ami" "amazon_linux" {
  most_recent = true
  owners = ["amazon"]

  filter {
    name = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
    
    filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# VPC Module
module "vpc" {
  source = "./modules/vpc"

  project_name        = var.project_name
  vpc_cidr_block            = "10.0.0.0/16"
  availability_zone   = var.availability_zone
  public_subnet = "10.0.1.0/24"
  private_subnet= "10.0.32.0/24"
  db_subnet= "10.0.64.0/24"
}

module "security_groups" {
  source = "./modules/sg"
  project_name = var.project_name
  vpc_id = module.vpc.vpc_id
}


module "ec2_bastion" {
  source = "./modules/ec2"
  ami = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"
  key_name = "kubuntu"
  sg_id = module.security_groups.public_sg
  subnet_id = module.vpc.public_subnet_id
  tags = "ec2-bastion"
}

module "ec2_private" {
  source = "./modules/ec2"
  ami = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"
  key_name = "kubuntu"
  sg_id = module.security_groups.private_sg
  subnet_id = module.vpc.private_subnet_id
  tags = "ec2-private"
}

