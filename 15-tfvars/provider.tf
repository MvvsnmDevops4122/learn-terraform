
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws" 
      version = "6.70.0"       
    }
  }

  backend "s3" {
    bucket       = "remote-state-terraform-devops" 
    key          = "workspace.tfstate"             
    region       = "us-east-1"                     
    encrypt   = true                  
    use_lockfile = true                            
  }
}


provider "aws" {
  region = "us-east-1" 
}
