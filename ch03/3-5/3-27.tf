resource "local_file" "name" {
  content = "123"
  filename = "${path.module}/abc.txt"
}

data "local_file" "abc" {
  filename = local_file.name.filename
}

resource "local_file" "def" {
    content = data.local_file.abc.content
    filename = "${path.module}/def.txt"  
}