# 1. 원본 instance 생성
resource "aws_instance" "original_instance" {
    ami = var.ami_id
    instance_type = var.instance_type
    associate_public_ip_address = true
    key_name = var.key_pair
    subnet_id = data.aws_subnet.public_subnet_1.id
    vpc_security_group_ids = [
        data.aws_security_group.ssh_sg.id,
        data.aws_security_group.web_sg.id
    ]
    tags = {
        Name = "${var.prefix}-original-instance"
    }
}

output "public_ip" {
    value = aws_instance.original_instance.public_ip
}