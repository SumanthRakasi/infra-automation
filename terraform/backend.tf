# Remote state: created once by ../bootstrap. Values are hardcoded here
# (they're not secrets — just resource names) so `terraform init` needs
# no extra flags.
terraform {
  backend "s3" {
    bucket         = "terraform-state-686827376687-infra-automation"
    key            = "infra-automation/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "infra-automation-terraform-locks"
    encrypt        = true
  }
}
