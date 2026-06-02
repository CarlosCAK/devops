provider "aws" {
  region = "us-west-2"
}

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "app_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"
  key_name = "iac-first-key-pair"
  # user_data = <<-EOF
  # #!/bin/bash
  # cd /home/ubuntu
  # echo "<h1>Terraformzada</h1>" > index.html
  # nohup busybox httpd -f -p 8080 > /home/ubuntu/server.log 2>&1 &
  # EOF
  tags = {
    Name = "terraform-aws-t"
  }
}
