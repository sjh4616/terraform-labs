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

                # 2. SSM Agent 설치 및 시작
                if ! snap list amazon-ssm-agent >/dev/null 2>&1; then
                  sudo snap install amazon-ssm-agent --classic
                fi
                sudo systemctl enable snap.amazon-ssm-agent.amazon-ssm-agent.service
                sudo systemctl start snap.amazon-ssm-agent.amazon-ssm-agent.service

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

# 2. 설치 완료 대기
resource "null_resource" "wait_for_installation" {
    depends_on = [aws_instance.original_instance]

    provisioner "local-exec" {
        command = "sleep 240" # 4분 대기
    }
}

# 3. AMI 생성
resource "aws_ami_from_instance" "original_instance_ami" {
    depends_on = [null_resource.wait_for_installation]
    name = "${var.prefix}-original-instance-ami"
    source_instance_id = aws_instance.original_instance.id
    snapshot_without_reboot = true
    tags = {
        Name = "${var.prefix}-original-instance-ami"
    }
}