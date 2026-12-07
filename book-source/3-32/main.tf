# variable "title" {
#   type        = string
#   description = "var String"
#   default     = "myString"
# }

# output "title-output" {
#     value = var.title
# }

# variable "number" {
#   type    = number
#   default = 123
# }
# output "number-output" {
#     value = var.number
# }

# variable "boolean" {
#   default = true
# }
# output "boolean-output" {
#     value = var.boolean
# }

# variable "list" {
#   default = [
#     "google", 
#     "vmware", 
#     "amazon", 
#     "microsoft"]
# }

# variable "map" { # Sorting
#   default = {
#     aws   = "amazon",
#     azure = "microsoft",
#     gcp   = "google"
#   }
# }
# output "map_output" {
#     value = var.map["gcp"]
# }

# output "list_index_0" {
#   value = var.list[2] # var.list.2
# }

# output "list_all" {
#   value = [ for name in var.list : upper(name) ]
# }

# variable "set" { # Sorting
#   type = set(string)
#   default = [
#     "google",
#     "vmware",
#     "amazon",
#     "microsoft"
#   ]
# }

# variable "object" {
#   type = object({ name = string, age = number })
#   default = {
#     name = "abc"
#     age  = 12
#   }
# }

# variable "tuple" {
#   type    = tuple([string, number, bool])
#   default = ["abc", 123, true]
# }

# variable "ingress_rules" { # optional ( >= terraform 1.3.0)
#   type = list(object({
#     port        = number,
#     description = optional(string),
#     protocol    = optional(string, "tcp"),
#   }))
#   default = [
#     { port = 80, description = "web" },
#   { port = 53, protocol = "udp" }]
# }