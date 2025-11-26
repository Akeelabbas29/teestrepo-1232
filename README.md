# Sample Terraform Project

This is a sample Terraform project that creates basic AWS infrastructure for testing purposes.

## Resources Created

This project creates the following AWS resources:

- **EC2 Instance** (t2.micro with Amazon Linux 2)
  - Runs a simple Apache web server
  - Has IAM role for S3 access

- **S3 Bucket**
  - Versioning enabled
  - Public access blocked
  - Used for data storage

- **Security Group**
  - Allows SSH (port 22) from anywhere
  - Allows HTTP (port 80) from anywhere
  - Allows all outbound traffic

- **IAM Role & Policy**
  - EC2 instance role
  - S3 read/write permissions

## Prerequisites

- Terraform >= 1.0
- AWS credentials configured (either via environment variables or AWS CLI)
- AWS account with permissions to create EC2, S3, IAM resources

## Variables

You can customize the deployment using these variables:

| Variable | Description | Default | Sensitive |
|----------|-------------|---------|-----------|
| `aws_region` | AWS region to deploy resources | `us-east-1` | No |
| `project_name` | Project name for resource naming | `enrealm-sample` | No |
| `environment` | Environment name (dev, staging, prod) | `dev` | No |
| `instance_type` | EC2 instance type | `t2.micro` | No |
| `db_password` | Database password (example) | `""` | **Yes** |
| `api_key` | API key for external services (example) | `""` | **Yes** |

**Note on Sensitive Variables:**
- `db_password` and `api_key` are marked as sensitive in Terraform
- These values won't be displayed in plan/apply output
- In Enrealm, these are encrypted at rest and in transit
- Leave empty if not needed for testing

## Usage

### Using Enrealm Platform

1. Push this code to a Git repository
2. Create a new Terraform project in Enrealm
3. Create a workspace pointing to this repository
4. Configure AWS credentials in the workspace
5. Run a plan to preview changes
6. Apply to create resources

### Local Testing

```bash
# Initialize Terraform
terraform init

# Preview changes
terraform plan

# Apply changes
terraform apply

# Destroy resources
terraform destroy
```

### Custom Variables

Create a `terraform.tfvars` file:

```hcl
aws_region    = "us-west-2"
project_name  = "my-project"
environment   = "staging"
instance_type = "t3.micro"

# Sensitive variables
db_password = "my-secure-password-123"
api_key     = "sk-1234567890abcdef"
```

### Configuring Sensitive Variables in Enrealm

1. Go to your workspace in Enrealm
2. Navigate to the "Variables" tab
3. Add sensitive variables:
   - Click "Add Variable"
   - Enter variable name (e.g., `db_password`)
   - Enter value
   - Check "Sensitive" checkbox
   - Save

Enrealm will:
- Encrypt the value at rest
- Encrypt during transmission
- Mask the value in logs and UI
- Inject it securely during Terraform runs

## Outputs

After applying, you'll get:

- `instance_id` - EC2 instance ID
- `instance_public_ip` - Public IP address
- `instance_public_dns` - Public DNS name
- `s3_bucket_name` - S3 bucket name
- `s3_bucket_arn` - S3 bucket ARN
- `security_group_id` - Security group ID
- `iam_role_arn` - IAM role ARN
- `website_url` - URL to access the web server
- `ssh_command` - Command to SSH into the instance

## Cost Estimate

This project creates AWS resources that incur costs:

- **EC2 t2.micro**: ~$8.35/month (free tier eligible)
- **S3 bucket**: ~$0.023/GB/month + request costs
- **Data transfer**: Variable based on usage

**Note**: If you're within AWS Free Tier limits, costs may be minimal or zero.

## Security Notes

- The security group allows SSH and HTTP from anywhere (0.0.0.0/0)
- For production use, restrict SSH to specific IP ranges
- No SSH key is configured - you'll need to add one for SSH access
- S3 bucket has public access blocked by default

## Cleanup

To avoid ongoing charges, destroy resources when done:

```bash
terraform destroy
```

Or use the Enrealm platform to run a destroy operation.

## Troubleshooting

### Authentication Errors

Make sure AWS credentials are configured:

```bash
export AWS_ACCESS_KEY_ID="your-access-key"
export AWS_SECRET_ACCESS_KEY="your-secret-key"
export AWS_DEFAULT_REGION="us-east-1"
```

### Bucket Name Conflicts

If you get a bucket name conflict, the random suffix should handle it. If issues persist, change the `project_name` variable.

### Permission Errors

Ensure your AWS credentials have permissions for:
- EC2 (instances, security groups)
- S3 (buckets)
- IAM (roles, policies, instance profiles)

## License

This is sample code for testing purposes.
