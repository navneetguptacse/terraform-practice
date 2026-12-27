# AWS Terraform practice

<a name="aws-credential-best-practices"></a>

## AWS Authentication

### Option 1 — AWS CLI (Recommended)

Configure AWS credentials locally using:

```bash
aws configure
```

```text
AWS Access Key ID [None]: <your-access-key-id>
AWS Secret Access Key [None]: <your-secret-access-key>
Default region name [None]: us-east-1
Default output format [None]: json
```

Verify authentication:

```bash
aws sts get-caller-identity
```

```json
{
    "UserId": "<your-user-id>",
    "Account": "<your-account-id>",
    "Arn": "arn:aws:iam::<your-account-id>:user/<your-username>"
}
```

Terraform automatically uses the configured credentials.

### Option 2 — Terraform Variables (Alternative)

Provide credentials directly in your local `terraform.tfvars` file:

```hcl
access_key = "<your-access-key-id>"
secret_key = "<your-secret-access-key>"
```

> **Note:** Never commit credentials to Git. Keep `terraform.tfvars` in `.gitignore`.

## Preview changes

Open [EC2](ec2-terraform-practice/) or [S3](s3-terraform-practice/). In that directory, copy `terraform.tfvars.example` to `terraform.tfvars` if needed, edit it and run the following commands.

```sh
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```
