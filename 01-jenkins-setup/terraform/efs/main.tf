provider "aws" {
  region = "ap-south-1"
}

module "efs_module" {
  source = "../modules/efs"
  vpc_id     = "vpc-09712600576636d39"
  subnet_ids = ["subnet-01ffa78313f8d6831", "subnet-0853b25c21c32a353", "subnet-0eb189e04a657bf15"]
}
