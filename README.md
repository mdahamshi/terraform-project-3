# Project 03 — Terraform Import & Lambda Function URL

A hands-on Terraform project focused on **resource imports**, **state management**, and deploying a public AWS Lambda function with a function URL endpoint. This project demonstrates how to bring existing cloud resources under Terraform management using `import` blocks and iteratively build out a complete serverless infrastructure.

## Architecture

```
                         ┌──────────────────────┐
                         │   Lambda Function     │
                         │  "terraform-lambda"   │
                         │  (Node.js 22.x)       │
                         └──────────┬───────────┘
                                    │
                    ┌───────────────┼───────────────┐
                    │               │               │
         ┌─────────▼──────┐  ┌─────▼──────┐  ┌─────▼──────────┐
         │  Function URL  │  │  Execution  │  │  CloudWatch    │
         │ (Public / NONE)│  │    Role     │  │  Log Group     │
         └────────────────┘  │ (IAM Role)  │  │ /aws/lambda/…  │
                             └──────┬──────┘  └────────────────┘
                                    │
                         ┌──────────▼──────────┐
                         │  IAM Managed Policy │
                         │ (Logging Permissions)│
                         └─────────────────────┘
```

## Features

- **Existing Resource Import** — Uses Terraform `import` blocks to adopt a pre-provisioned Lambda function, IAM role, managed policy, and CloudWatch log group into state
- **Configuration Generation** — Leverages `terraform plan -generate-config-out=generated.tf` to scaffold resource configurations from existing infrastructure
- **Public Lambda Function URL** — Deploys a publicly accessible HTTP endpoint (`authorization_type = "NONE"`) backed by the Lambda function
- **Data-Driven IAM Policies** — Dynamically builds execution policies using `aws_iam_policy_document` data sources with caller identity and region lookups
- **Archive Provider** — Automatically zips the Lambda source code at plan/apply time using the `hashicorp/archive` provider
- **Default Tags** — Consistent tagging across all resources via provider-level `default_tags`

## Resources Provisioned

| Resource | Description |
|---|---|
| `aws_lambda_function.this` | Node.js 22.x Lambda function with x86_64 architecture |
| `aws_lambda_function_url.this` | Public HTTP endpoint for the Lambda function |
| `aws_lambda_permission.function_url_invoke_function` | Allows public invocation of the function URL |
| `aws_iam_role.lambda_role` | IAM role with Lambda trust policy |
| `aws_iam_policy.lambda_execution` | Managed policy granting CloudWatch log access |
| `aws_cloudwatch_log_group.lambda` | Log group for Lambda execution logs |
| `data.archive_file.lambda` | Local ZIP archive of the Lambda source code |

## Lambda Function

The handler (`build/index.mjs`) returns a greeting response:

```javascript
export const handler = async (event, context) => {
  return "Hello Sarah from Terraform, Hey Amenah :)"
};
```

## Prerequisites

- Terraform >= 1.7.0, < 2.0.0
- AWS CLI configured with appropriate credentials
- An existing Lambda function, IAM role, and CloudWatch log group (if using import workflow)

## Usage

```bash
# Initialize Terraform
terraform init

# Review the execution plan
terraform plan

# Apply the configuration
terraform apply

# Retrieve the Lambda function URL
terraform output lambda_url
```

## Outputs

| Name | Description |
|---|---|
| `lambda_url` | The public URL of the Lambda function |

## Import Workflow (Learning Path)

The commit history traces a deliberate learning progression:

1. Initial resource creation with `aws_lambda_function`
2. Adoption of existing resources using `import` blocks:
   - Lambda function
   - IAM role
   - IAM managed policy
   - CloudWatch log group
3. Transition from hardcoded ARNs to data-source-driven IAM policies
4. Addition of the public function URL with public invoke permissions
5. Provider-level default tags and logging configuration

This mirrors a real-world migration scenario where you bring existing infrastructure under Infrastructure as Code (IaC) management.

## Project Structure

```
.
├── build/
│   └── index.mjs              # Lambda handler source code
├── provider.tf                 # AWS provider & Terraform configuration
├── lambda.tf                   # Lambda function, URL, and permissions
├── iam.tf                      # IAM role, policy, and data sources
├── cloudwatch.tf               # CloudWatch log group
├── outputs.tf                  # Output definitions
├── .gitignore                  # Terraform-appropriate ignore rules
└── lambda.zip                  # Generated archive 
```
