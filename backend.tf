terraform {
    backend "s3" {
        key = "terraform-state/terraform.tfstate"
        bucket = "terraform-aws-s3-state-store"
        region = "ap-south-2"
        dynamodb_table = "terraform-state-file-locking"
    }
}