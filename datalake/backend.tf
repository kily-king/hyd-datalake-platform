terraform {
  backend "s3" {
    bucket               = "cats-pub-terraform-remote-backend-state"
    key                  = "terraform.tfstate"
    region               = "us-west-2"
    workspace_key_prefix = "terraform-cats-pub-hyderabad-ods/datalake/tfstates"
    dynamodb_table       = "cats-pub-terraform-remote-backend-444444444444"
    assume_role = {
      role_arn    = "arn:aws:iam::444444444444:role/compute-service-role/github-backend-access"
      max_retries = 3
    }
  }
}
