data "aws_ami" "amzn-linux-2023-ami" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}

resource "aws_instance" "ssm_host" {
  ami                    = data.aws_ami.amzn-linux-2023-ami.id
  instance_type          = var.instance_type
  key_name               = var.key_name
  subnet_id              = var.subnet_id
  vpc_security_group_ids = var.vpc_security_group_ids
  iam_instance_profile   = var.iam_instance_profile_name
  user_data              = <<-EOF
              #!/bin/bash
            
              # Install telnet
              dnf install -y telnet

              EOF

  tags = merge(
    var.tags,
    { Name = "${var.instance_name}" }
  )
}