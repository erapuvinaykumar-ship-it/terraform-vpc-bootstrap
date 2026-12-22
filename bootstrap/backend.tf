terraform {
  backend "s3" {
    bucket       = "vinay-team-terraform-state-22122026"
    key          = "bootstrap/terraform.tfstate"
    region       = "ap-southeast-1"
    encrypt      = true
    use_lockfile = true
  }
}
