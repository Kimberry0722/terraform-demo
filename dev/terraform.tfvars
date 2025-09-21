env     = "dev"
project = "kim-project"
owner   = "Kimberly"

region   = "ap-southeast-1"
vpc_cidr = "192.168.0.0/16"

public_subnets = {
  "ap-southeast-1a" = "192.168.10.0/24"
  "ap-southeast-1b" = "192.168.11.0/24"
}

private_subnets = {
  "ap-southeast-1a" = "192.168.20.0/24"
  "ap-southeast-1b" = "192.168.21.0/24"
}
