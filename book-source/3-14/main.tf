resource "local_file" "abc" {
  content  = "def!"
  filename = "${path.module}/abc.txt"
}

resource "aws_instance" "web" {
  ami = "ami-0c55b159cbfafe1f0"
  instance_type = "t3.micro"
}