# AWS provider and input variables.


provider "aws" {
  region = "us-east-1"
  access_key = var.access_key
  secret_key = var.secret_key
}

variable "access_key" {
 description = "access key for root user, entered after terraform apply command" 
 
}

variable "secret_key" {
  description = "secret key for root user, entered after terraform apply command"
  
}