provider "aws" {
  region = "ap-south-1"
}
 
resource "aws_instance" "web" {
  ami           = "ami-0d23bcc496f71e613"
  instance_type = "t3.micro"
 
  tags = {
    Name = "terraform"
  }
}
output "instance_id" {
  value = aws_instance.web.id
  }
