variable "ami_id" {
  type    = string
  default = "ami-0f880068ea8cb0f49"
}

variable "public_key_path" {
  type    = string
  default = "/devops-tools/jenkins/id_rsa.pub"
}

variable "efs_mount_point" {
  type        = string
  description = "DNS name of the Jenkins EFS filesystem"
}
