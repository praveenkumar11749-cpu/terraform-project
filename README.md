# Terraform AWS VPC + EC2 modular project

## Resources created
- One VPC with DNS support
- One public subnet
- Internet Gateway and public route table
- One EC2 instance using the latest Amazon Linux 2023 x86_64 AMI from AWS SSM
- Security group with HTTP access and optional restricted SSH access

## Requirements
- Terraform 1.5+
- AWS CLI configured (`aws configure`) or another supported AWS credential method
- AWS permissions to create VPC, subnet, internet gateway, route table, security group, EC2, and read the public SSM parameter

## Deploy (Windows PowerShell or Linux terminal)
Run each command from this project root:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Review the plan and type `yes` only if it is correct.

## Optional SSH access
Create or select an EC2 key pair in the same AWS region. Then create `terraform.tfvars` in this folder:

```hcl
key_name         = "YOUR_EXISTING_KEY_PAIR_NAME"
ssh_allowed_cidr = "YOUR_PUBLIC_IP/32"
```

Replace both examples with your real values. Keep `terraform.tfvars` private; it is excluded by `.gitignore`. If `ssh_allowed_cidr` is empty, port 22 is not opened.

## Useful commands
```bash
terraform output
terraform show
terraform destroy
```

Review the destroy plan before confirming. Destroy removes resources managed by this configuration.

## Important notes
- Default region is `ap-south-1` (Mumbai); change `aws_region` if needed.
- Default instance type is `t3.micro`, but availability, account quotas, and pricing vary.
- HTTP port 80 is open to the internet for a basic web-hosting demo. Remove that ingress rule if not needed.
- This is a learning example, not a production-ready network design. It creates a public EC2 instance and does not configure NAT, private subnets, backups, monitoring, or remote Terraform state.
- AWS charges may apply while resources exist.
