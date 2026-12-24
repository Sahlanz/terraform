terraform {
  backend "s3" {
    bucket  = "lks-url-tfstate-sahlan-02"
    key     = "url-shortener/terraform.tfstate"
    region  = "us-east-1"
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "latihan" {
  bucket = "lks-url-latihan-sahlan-02"
}
