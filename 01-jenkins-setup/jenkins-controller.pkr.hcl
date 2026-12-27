locals {
  controller_app_name = "jenkins-controller-updated"
}

source "amazon-ebs" "jenkins" {
  ami_name      = "${local.controller_app_name}"
  instance_type = "t2.micro"
  region        = "ap-south-1"
  source_ami    = "${var.ami_id}"
  ssh_username  = "ubuntu"
  tags = {
    Env  = "dev"
    Name = "${local.controller_app_name}"
  }
}

build {
  sources = ["source.amazon-ebs.jenkins"]

  provisioner "ansible" {
    playbook_file   = "ansible/jenkins-controller.yaml"
    user            = "ubuntu"
    extra_arguments = ["--extra-vars", "ami-id=${var.ami_id} efs_mount_point=${var.efs_mount_point}", "--scp-extra-args", "'-O'", "--ssh-extra-args", "-o IdentitiesOnly=yes -o HostKeyAlgorithms=+ssh-rsa"]
  }

  post-processor "manifest" {
    output     = "manifest.json"
    strip_path = true
  }
}
