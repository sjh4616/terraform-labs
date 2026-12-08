# 1. 로드밸런스 생성
resource "aws_lb" "alb" {
    name              = "${var.prefix}-alb"
    internal          = false
    load_balancer_type = "application"
    security_groups   = [data.aws_security_group.web_sg.id]
    subnets           = data.aws_subnets.public_subnets.ids
    tags = {
        Name = "${var.prefix}-alb"
    }
}

# 2. 대상그룹 생성
# 2-1. WAS 대상그룹 생성
resource "aws_lb_target_group" "was_target_group" {
    name     = "${var.prefix}-was-target-group"
    port     = 80
    protocol = "HTTP"
    vpc_id   = data.aws_vpc.vpc.id
    health_check {
        path                = "/"
        protocol            = "HTTP"
        interval            = 30
        timeout             = 5
        healthy_threshold   = 2
        unhealthy_threshold = 2
        matcher             = "200"
    }
    tags = {
        Name = "${var.prefix}-was-target-group"
    }
}

# 2-2. Jenkins 대상그룹 생성
resource "aws_lb_target_group" "jenkins_target_group" {
    name     = "${var.prefix}-jenkins-target-group"
    port     = 8080
    protocol = "HTTP"
    vpc_id   = data.aws_vpc.vpc.id
    health_check {
        path                = "/login"
        protocol            = "HTTP"
        interval            = 30
        timeout             = 5
        healthy_threshold   = 2
        unhealthy_threshold = 2
        matcher             = "200"
    }
    tags = {
        Name = "${var.prefix}-jenkins-target-group"
    }
}

# 3. 리스너 생성
resource "aws_lb_listener" "alb_listener" {
    load_balancer_arn = aws_lb.alb.arn
    port              = 443
    protocol          = "HTTPS"
    ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-2021-06"
    certificate_arn   = data.aws_acm_certificate.cert.arn
    default_action {
        type             = "forward"
        target_group_arn = aws_lb_target_group.was_target_group.arn
    }
}

# 4. 리스너 규칙 생성
# 4-1. WAS 리스너 규칙 생성 (aws00-was.busanit.com)
resource "aws_lb_listener_rule" "was_listener_rule" {
    listener_arn = aws_lb_listener.alb_listener.arn
    priority     = 100
    action {
        type             = "forward"
        target_group_arn = aws_lb_target_group.was_target_group.arn
    }
    condition {
        host_header {
            values = ["${var.prefix}-was.${var.domain_name}"]
        }
    }
}
# 4-2. Jenkins 리스너 규칙 생성 (aws00-jenkins.busanit.com)
resource "aws_lb_listener_rule" "jenkins_listener_rule" {
    listener_arn = aws_lb_listener.alb_listener.arn
    priority     = 200
    action {
        type             = "forward"
        target_group_arn = aws_lb_target_group.jenkins_target_group.arn
    }
    condition {
        host_header {
            values = ["${var.prefix}-jenkins.${var.domain_name}"]
        }
    }
}