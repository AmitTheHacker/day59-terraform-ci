terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.5" }
  }
}
resource "local_file" "ci_check" {
  filename = "${path.module}/fail.txt"
  content  = "Bad formatting test"
}
