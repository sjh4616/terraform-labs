resource "null_resource" "example" {
    connection {
        type = "ssh"
        user = "ubuntu"
        private_key = file("~/.ssh/aws00-key.pem")
        host = "3.34.141.127"
    }
    provisioner "remote-exec" {
        inline = [
            "echo remote-exec provisioner test > ~/test.txt"
        ]
    }
}