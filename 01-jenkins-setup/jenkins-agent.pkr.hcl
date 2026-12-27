locals {
  agent_app_name = "jenkins-agent"
}

source "amazon-ebs" "jenkins" {
  ami_name             = "${local.agent_app_name}"
  instance_type        = "t3.micro"
  region               = "ap-south-1"
  availability_zone    = "ap-south-1b"
  source_ami           = "${var.ami_id}"
  ssh_username         = "ubuntu"
  iam_instance_profile = "jenkins-instance-profile"
  tags = {
    Env  = "dev"
    Name = "${local.agent_app_name}"
  }
}

build {
  sources = ["source.amazon-ebs.jenkins"]

  provisioner "ansible" {
    playbook_file   = "ansible/jenkins-agent.yaml"
    user            = "ubuntu"
    extra_arguments = ["--extra-vars", "public_key_path=${var.public_key_path}", "--scp-extra-args", "'-O'", "--ssh-extra-args", "-o IdentitiesOnly=yes -o HostKeyAlgorithms=+ssh-rsa"]
  }

  post-processor "manifest" {
    output     = "manifest.json"
    strip_path = true
  }
}
