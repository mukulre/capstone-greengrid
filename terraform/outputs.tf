output "public_ip" { value = aws_instance.web.public_ip }
output "instance_id" { value = aws_instance.web.id }
output "bucket" { value = aws_s3_bucket.artifacts.bucket }
