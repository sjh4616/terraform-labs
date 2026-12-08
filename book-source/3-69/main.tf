variable "sensitive_content" {
  default = "foo"
  type        = string
  #sensitive   = false # 민감 정보라서 plan, apply 시 화면에 출력되지 않음
}
resource "local_file" "foo" {
  content     = upper(var.sensitive_content)
  filename    = "${path.module}/foo.txt"
  
  provisioner "local-exec" {
    command = "echo The content is ${self.content}"
  }
  provisioner "local-exec" {
    command = "abc"
    on_failure = continue # 오류가 나도 계속(continue) 진행
  }
  provisioner "local-exec" {
    when    = destroy  # 리소스 삭제 될 때 실행
    command = "echo The deleting filename is ${self.filename}"
  }
}