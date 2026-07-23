variable "vpc_cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "public_subnet_1a_cidr_block" {
  description = "The CIDR block for the public subnet 1a "
  type        = string
}


variable "public_subnet_1b_cidr_block" {
  description = "The CIDR block for the public subnet 1b "
  type        = string
}

variable "private_subnet_1a_cidr_block" {
  description = "The CIDR block for the private subnet 1a "
  type        = string
}


variable "private_subnet_1b_cidr_block" {
  description = "The CIDR block for the private subnet 1b"
  type        = string
}

variable "private_database_subnet_1a_cidr_block" {
  description = "The CIDR block for the private database subnet 1a"
  type        = string
  
}

variable "private_database_subnet_1b_cidr_block" {
  description = "The CIDR block for the private database subnet 1b"
  type        = string
}


variable "az_1a" {
  description = "The availability zone for the  subnet 1a"
  type        = string


}

variable "az_1b" {
  description = "The availability zone for the  subnet 1b"
  type        = string

}

