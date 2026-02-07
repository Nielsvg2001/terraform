output "generated_server_name" {
  value = { for key, value in random_pet.server_name : key => value.id }
}
