provider "aws" {
  region = "ap-south-1"
}
 
resource "aws_instance" "web" {
  ami           = "ami-09a29275b0463f8dd"
  instance_type = "t3.micro"
 
  tags = {
    Name = "terraform"
  }
}
output "instance_id" {
  value = aws_instance.web.id
  }
