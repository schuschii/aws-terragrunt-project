include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules/ec2"
}

dependency "networking" {
  config_path = "../networking"
}

inputs = {
  vpc_id     = dependency.networking.outputs.vpc_id
  subnet_id  = dependency.networking.outputs.public_subnet_id
  allowed_ssh_cidr = get_env("SSH_ALLOWED_CIDR")
}