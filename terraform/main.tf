provider "aws" {
  region = var.region
}

resource "aws_vpc" "devops_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "DevOps-VPC"
  }
}

resource "aws_subnet" "devops_subnet" {
  vpc_id            = aws_vpc.devops_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "${var.region}a"
  tags = {
    Name = "DevOps-Subnet"
  }
}

resource "aws_instance" "devops_server" {
  ami           = var.ami_id
  instance_type = "t2.micro"
  subnet_id     = aws_subnet.devops_subnet.id
  tags = {
    Name = "DevOps-Server"
  }
}

resource "aws_s3_bucket" "devops_bucket" {
  bucket = "devops-shridhar-bucket"
  tags = {
    Name = "DevOps-Bucket"
  }
}

resource "aws_iam_role" "devops_role" {
  name = "devops-ec2-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
    }]
  })
}
