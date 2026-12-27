# Create multiple S3 buckets

Follow the [AWS profile setup](../README.md#aws-credential-best-practices). Edit your local `terraform.tfvars`, or copy `terraform.tfvars.example` if starting fresh. Keep the existing `bucket_name` when scaling an existing deployment.

```hcl
bucket_name  = "my-unique-project-abc123"
bucket_count = 3
```

This example creates `my-unique-project-abc123`, `my-unique-project-abc123-2` and `my-unique-project-abc123-3`. Each name must be globally unique within the AWS partition and fit within 63 characters including the suffix. Each bucket's lowercase `name` tag matches its name.

The count is the desired total. It defaults to one when omitted. The example file requests two. Terraform maps the original bucket to index zero without changing its name.

Run `terraform init` and `terraform plan` before applying. Reducing the count schedules the highest indexes for deletion. Back up any data first. Terraform will fail to delete a nonempty bucket with this configuration.

After applying, `terraform output` shows `bucket_name` and `bucket_arn` as lists in matching index order, even for a single bucket.

Run `terraform test` with Terraform 1.7 or newer to check the configuration with a mocked AWS provider.
