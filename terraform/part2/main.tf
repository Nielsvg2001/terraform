locals {
  environments = toset(["dev", "test", "prod"])
}


resource "random_pet" "server_name" {
  for_each = local.environments

  length = 2
  prefix = "${each.key}-${var.prefix}"
}
