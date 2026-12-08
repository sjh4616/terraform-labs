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

    # user_data 설치
    user_data = <<-EOF
                #!/bin/bash

                # 1. 시스템 업데이트 및 필수 유틸리티 설치
                apt-get update -y
                apt-get install -y fontconfig curl wget git unzip ruby-full
                apt-get install -y --reinstall ca-certificates
                update-ca-certificates --fresh

                # 2. 
                sudo systemctl enable amazon-ssm-agent
                sudo systemctl start amazon-ssm-agent

                # 2. AWS CLI v2 설치
                cd /tmp
                curl -s "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
                unzip -q awscliv2.zip
                ./aws/install --update
                rm -rf /tmp/aws /tmp/awscliv2.zip

                # 3. Code Deploy Agent 설치
                cd /home/ubuntu
                wget -q https://aws-codedeploy-ap-northeast-2.s3.ap-northeast-2.amazonaws.com/latest/install
                chmod +x ./install
                ./install auto
                systemctl enable codedeploy-agent
                systemctl start codedeploy-agent
                rm -f ./install

                # 4. Docker 설치
                ${file("${path.module}/user_data/install-docker.sh")}
                EOF

    tags = {
        Name = "${var.prefix}-original-instance"
    }
}

output "public_ip" {
    value = aws_instance.original_instance.public_ip
}