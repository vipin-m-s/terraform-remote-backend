provider "aws" {
    region = "ap-south-2"
}

resource "aws_s3_bucket" "s3_state_file_storage" {
    bucket = "terraform-aws-s3-state-store"
}

resource "aws_dynamodb_table" "dynamo_state_file_locking" {
    name           = "terraform-state-file-locking"
    billing_mode   = "PAY_PER_REQUEST"
    hash_key       = "LockID"

    attribute {
        name = "LockID"
        type = "S"
    }
}

resource "aws_instance" "webapp" {
    ami = "ami-00e42015cc6980619"
    instance_type = "t3.micro"
}