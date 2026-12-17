# Adopt the VPC's default security group and strip all its rules, so anything
# launched without an explicit security group gets no network access.
resource "aws_default_security_group" "this" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = "${var.name}-default-deny"
  }
}

# No inbound traffic unless allowed_https_cidrs is set; outbound is HTTPS only.
resource "aws_security_group" "app" {
  name_prefix = "${var.name}-app-"
  description = "Locked-down application security group"
  vpc_id      = aws_vpc.this.id

  tags = {
    Name = "${var.name}-app"
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_vpc_security_group_ingress_rule" "https" {
  for_each = var.allowed_https_cidrs

  security_group_id = aws_security_group.app.id
  description       = "HTTPS from ${each.value}"
  cidr_ipv4         = each.value
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
}

resource "aws_vpc_security_group_egress_rule" "https" {
  security_group_id = aws_security_group.app.id
  description       = "HTTPS outbound"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
}
