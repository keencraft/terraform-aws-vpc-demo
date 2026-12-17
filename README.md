# terraform-aws-vpc-demo
Terraform code that builds an AWS VPC with public and private subnets, an internet gateway, and a locked-down security group.

## What it creates
- A VPC (`10.0.0.0/16` by default) with one public and one private subnet in each of two availability zones
- An internet gateway routed to the public subnets only
- An application security group with no inbound access by default, and outbound limited to HTTPS
- The VPC's default security group, stripped of all rules
- Optionally, a single NAT gateway for the private subnets (off by default because it is billed hourly)

## Usage
```sh
terraform init
terraform fmt -check
terraform validate
terraform plan    # needs AWS credentials
```

## Main settings
| Variable | Default | Purpose |
| --- | --- | --- |
| `region` | `us-east-1` | AWS region |
| `name` | `vpc-demo` | Name prefix for resources |
| `vpc_cidr` | `10.0.0.0/16` | VPC address range (/16 to /20) |
| `az_count` | `2` | Availability zones to span (1 to 3) |
| `enable_nat_gateway` | `false` | Give private subnets outbound internet access |
| `allowed_https_cidrs` | `[]` | CIDR blocks allowed in on port 443 (`/0` is rejected) |
