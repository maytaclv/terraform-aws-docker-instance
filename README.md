# Terraform AWS Docker Instance Module

This module provisions an AWS EC2 instance running Amazon Linux 2023 with Docker installed.

## Usage

```hcl
provider "aws" {
  region = "us-east-1"
}

module "docker_instance" {
  source   = "melek/docker-instance/aws"
  key_name = "clarusway"
}
