# Configure the AWS provider
provider "aws" {
  region = var.aws_region
}

# Create an EC2 instance
resource "aws_instance" "example" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.small"

}

# Create a S3 bucket
resource "aws_s3_bucket" "terraform_state" {
  bucket		  = "xyd3s10-dev"

  lifecycle {
    prevent_destroy = true
  }
}