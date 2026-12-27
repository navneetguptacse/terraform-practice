# EC2 instance count

Follow the [AWS profile setup](../README.md#aws-credential-best-practices). In this directory, edit your existing `terraform.tfvars` or copy `terraform.tfvars.example` if starting fresh. Replace the placeholders and set the desired **total** number of instances.

```hcl
instance_name  = "practice"
instance_count = 3
```

Omitting the count defaults to one. The example file requests two. Each instance uses the same AMI, instance type, key pair and security group, with its own public IP and encrypted root volume. Costs increase with the count.

| Count | EC2 `name` tags |
| --- | --- |
| 1 | `practice` |
| 2 | `practice-1`, `practice-2` |
| 3 | `practice-1`, `practice-2`, `practice-3` |

Run `terraform init` and `terraform plan` before applying. The migration maps the original unindexed instance to index 0. Scaling from one to two updates the first instance’s lowercase `name` tag. Reducing the count destroys the highest indexes and their root volumes. Check the plan for unexpected replacements.

After applying, run `terraform output`. The instance outputs are lists in index order, even for one instance. For example, `instance_id[0]` and `public_ip[0]` describe the same instance. The shared `security_group_id` is a single value.

Run `terraform test` with Terraform 1.7 or later to check the configuration using a mock AWS provider.
