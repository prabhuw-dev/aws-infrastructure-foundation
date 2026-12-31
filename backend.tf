terraform {
  backend "s3" {
    bucket = "aws-infra-foundation"
    region = "us-east-2"
    key = "state/terraform.tfstate"
    use_lockfile = true
  }
}
