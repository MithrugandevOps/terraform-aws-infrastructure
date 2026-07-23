module "vpc" {
  source = "../../../modules/vpc"

  vpc_cidr_block                        = "10.0.0.0/16"
  public_subnet_1a_cidr_block           = "10.0.1.0/24"
  public_subnet_1b_cidr_block           = "10.0.2.0/24"
  private_subnet_1a_cidr_block          = "10.0.10.0/24"
  private_subnet_1b_cidr_block          = "10.0.20.0/24"
  private_database_subnet_1a_cidr_block = "10.0.30.0/24"
  private_database_subnet_1b_cidr_block = "10.0.40.0/24"
  az_1a                                 = "us-east-1a"
  az_1b                                 = "us-east-1b"
}