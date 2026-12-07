variable "names" {
  default = ["a", "b", "c"]
}

resource "local_file" "abc" {  
  content  = jsonencode([for s in var.names : upper(s)])
  filename = "${path.module}/abc.txt"
}