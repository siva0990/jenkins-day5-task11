resource "terraform_data" "demo" {
  for_each = toset([var.environment])

  input = "Jenkins Day 2 Terraform Assignment-${each.key}"
}
