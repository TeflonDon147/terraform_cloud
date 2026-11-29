provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Environment = "Devolopment"
      Service     = "VPC"
      ManagedBy   = "Teflon"
    }
  }
}

provider "aws" {
  alias  = "europe"
  region = var.region1
}

terraform {
  required_version = "1.17.2"

  cloud {

    organization = "maya-diana"

    workspaces {
      name = "Teflon_cloudOps"
    }
  }
}


