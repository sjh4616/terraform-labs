resource "local_file" "abc" {
  for_each = {
    a = "content a"
    b = "content b"
  }

  content  = each.value
  filename = "${path.module}/file_${each.key}.txt"
}