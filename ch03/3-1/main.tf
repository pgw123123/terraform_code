variable "filename" {
  default = "step6.txt"  
}
resource "local_file" "step6" {
  content  = "lifecycle - step6"
  filename = "${path.module}/${var.filename}"



  lifecycle {
    precondition {
      condition = var.filename == "step6.txt"
      error_message = "file name is not \"step6.txt\""
    }
 }
}  

