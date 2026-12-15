# Remote state in S3 with native S3 state locking (Terraform >= 1.10).
# Update `bucket` and `region` to match your bootstrap S3 bucket before running `terraform init`.
terraform {
  backend "s3" {
    bucket       = "tf-rmt"
    key          = "ecs-app/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
