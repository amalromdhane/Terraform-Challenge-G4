terraform {
  backend "s3" {
    bucket = "cim4c-g4-terraform-state-2026"
    key    = "terraform/terraform.tfstate"
    region = "us-east-1"
    profile      = "terraform-lab"
    use_lockfile = true
  }
}  