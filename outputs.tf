output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}


output "bastion_public_ip" {
  description = "Public IP address of the bastion host"
  value       = module.ec2_bastion.bastion_public_ip
}
