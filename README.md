# Cloud Programming Project

Terraform deploys a private S3 bucket, uploads `index.html`, and serves it through a CloudFront distribution with HTTPS.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) 1.0 or newer
- An AWS account with permissions to create S3 buckets, CloudFront distributions, and related IAM policies
- AWS access key and secret key for a user with those permissions

## Quick start

Open a terminal in this project folder.

### 1. Initialize Terraform

Downloads the AWS provider and prepares the working directory.

```powershell
terraform init
```

### 2. Review the plan (optional)

Shows what will be created without making changes.

```powershell
terraform plan -var="access_key=YOUR_ACCESS_KEY" -var="secret_key=YOUR_SECRET_KEY"
```

Replace `YOUR_ACCESS_KEY` and `YOUR_SECRET_KEY` with your AWS credentials.

### 3. Deploy

Creates the S3 bucket, uploads the webpage, and provisions CloudFront. When it finishes, Terraform prints outputs in the terminal (website URL and next steps).

```powershell
terraform apply -var="access_key=YOUR_ACCESS_KEY" -var="secret_key=YOUR_SECRET_KEY"
```

Type `yes` when prompted to confirm.


### 4. Open the site

After `apply` succeeds, use the `website_url` output or run:

```powershell
terraform output website_url
```

Open that URL in a browser. CloudFront can take **5–15 minutes** on first deploy before the site responds.

### 5. Tear down

Removes all resources created by this project.

```powershell
terraform destroy -var="access_key=YOUR_ACCESS_KEY" -var="secret_key=YOUR_SECRET_KEY"
```


## Project layout

| File | Purpose |
|------|---------|
| `configure.tf` | AWS provider and credential variables |
| `s3_bucket.tf` | Private S3 bucket, bucket policy, and `index.html` upload |
| `cloudfront.tf` | CloudFront distribution and origin access control |
| `outputs.tf` | Website URL and post-deploy instructions (shown in terminal) |
| `index.html` | Static page served by CloudFront |