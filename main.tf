//This the code for vpc

resource "aws_vpc" "my-vpc" {
  cidr_block = "10.0.0.0/16" // class B 65K

  tags = {
    Name = "Terraform-vpc"
    env = "Dev"
  }
}

// internet gateway
 resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.my-vpc.id

  tags = {
    Name = "Terraform-IGW"
  }
}
// subnet creation
resource "aws_subnet" "Public1" {
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = "10.0.1.0/24" // class C 254 IPS
  availability_zone = "us-east-1a"

tags = {
    Name = "Terraform-public-sub1"
  }
}
resource "aws_subnet" "Public2" {
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = "10.0.2.0/24" // class C 254 IPS
  availability_zone = "us-east-1b"


  tags = {
    Name = "Terraform-public-sub2"
  }
}
// subnet creation private
resource "aws_subnet" "Private1" {
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = "10.0.3.0/24" // class C 254 IPS
  availability_zone = "us-east-1a"

tags = {
    Name = "Terraform-private-sub1"
  }
}
resource "aws_subnet" "private4" {
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = "10.0.4.0/24" // class C 254 IPS
  availability_zone = "us-east-1b"


  tags = {
    Name = "Terraform-prprivate-sub2"
  }
}