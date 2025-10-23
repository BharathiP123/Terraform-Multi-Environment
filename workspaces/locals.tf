locals {
  env_name = lookup(var.environment, terraform.workspace)
  common_name = "${var.project}-${local.env_name}"
  common_tags = {
    Project = var.project
    Terraform = "true"
  }
}