provider "aws" {
  region = "ap-south-1"
}

module "efs_module" {
  source = "../modules/efs"

  vpc_id = "vpc-0bc8135cdd83d38d1"

  subnet_ids = [
    "subnet-0d3a2940c03d9ec0d", # ap-south-1a
    "subnet-0b1bf9465000540d6", # ap-south-1b
    "subnet-030e0b343d58e2e39"  # ap-south-1c
  ]
}
