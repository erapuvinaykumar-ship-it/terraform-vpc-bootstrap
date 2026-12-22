resource "aws_security_group" "this" {
  name        = "team-security-group"
  description = "Security group for team VPC"
  vpc_id      = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "team-security-group"
  }
}
