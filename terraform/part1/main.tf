terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "2.6.1"
    }
  }
}


resource "local_file" "hello_world" {
  content  = "# Hello World\n\nWelcome to your Terraform introduction cource"
  filename = "${path.module}/hello-world.txt"
}
