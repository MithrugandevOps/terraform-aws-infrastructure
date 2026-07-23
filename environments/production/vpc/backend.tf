terraform {
  backend "s3" {
    bucket         = "mithru-terraform-state-bucket"
    key            = "production/vpc/terraform.tfstate"
    region         = "us-east-1"
    encrypt = true
    use_lockfile = true
    
  }
}