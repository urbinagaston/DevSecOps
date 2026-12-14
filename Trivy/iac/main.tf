resource "aws_s3_bucket" "insecure_demo" {
  bucket = "devsecops-trivy-demo-insecure-bucket"
}

resource "aws_security_group" "open_ssh" {
  name        = "allow-all-ssh"
  description = "Insecure SG for Trivy IaC demo"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
