terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

variable "environment" {
  type    = string
  default = "ci-validation"
}

resource "local_file" "ci_check" {
  filename = "${path.module}/${var.environment}.txt"
  content  = "Verified by GitHub Actions CI!"
}
