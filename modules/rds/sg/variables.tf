variable "sg_name" {
  type        = string
  description = "Name of the RDS MariaDB security group"
  default     = "rds-mariadb-sg"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID where the SG will be created"
}

variable "ingress_security_group_ids" {
  type        = list(string)
  description = "List of security group IDs allowed to access the database"
  default     = []
}

variable "egress_cidr_blocks" {
  type        = list(string)
  description = "List of CIDR blocks allowed for outbound traffic"
  default     = ["0.0.0.0/0"]
}

variable "db_port" {
  type        = number
  description = "Port used by the database"
  default     = 3306
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the security group"
  default     = {}
}