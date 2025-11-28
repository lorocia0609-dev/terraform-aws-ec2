terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region                      = var.aws_region

  # Credenciales ficticias para permitir plan local sin cuenta real
  access_key                  = "AKIAEXAMPLE"
  secret_key                  = "EXAMPLESECRETKEY"

  # Opciones para evitar validaciones/remotos durante desarrollo
  skip_credentials_validation = true
  skip_get_ec2_platforms      = true
  skip_requesting_account_id  = true
  skip_region_validation      = true
}
