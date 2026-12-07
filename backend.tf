terraform {
  backend "s3" {
    bucket = "cim4c-groupe4-terraform-state-2026"
    key    = "terraform/amal/terraform.tfstate"
    region = "us-east-1"
    profile      = "terraform-lab"
    use_lockfile = true
  }
}  