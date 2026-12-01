resource "local_file" "maybe" {
  count = var.file_create ? 1 : 0
  content = var.content
  filename = "${path.module}/maybe.txt"
}

variable "file_create" {
  type    = bool
  default = true
}

variable "content" {
  type    = string
  description = "파일이 생성되는 경우에 내용이 비어있는지 확인합니다."

  validation {
    condition     = var.file_create == true ? length(var.content) > 0 : true
    error_message = "파일 내용이 비어있을 수 없습니다."
  }
}

