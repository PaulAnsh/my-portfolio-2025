# Portfolio Website - Terraform Deployment

This Terraform configuration deploys your portfolio website to AWS with:
- S3 bucket for static website hosting
- CloudFront CDN for HTTPS and global distribution
- Automatic bucket policies and permissions

## Prerequisites

1. AWS CLI installed and configured
2. Terraform installed (>= 1.0)
3. AWS credentials configured (`aws configure`)

## Deployment Steps

### 1. Update Configuration

Edit `variables.tf` and change the `bucket_name` to something unique:

```hcl
variable "bucket_name" {
  default = "your-unique-name-portfolio-2024"
}
```

### 2. Initialize Terraform

```bash
cd terraform
terraform init
```

### 3. Review the Plan

```bash
terraform plan
```

### 4. Deploy

```bash
terraform apply
```

Type `yes` when prompted.

### 5. Get Your URLs

After deployment completes, Terraform will output:
- S3 Website URL (HTTP)
- CloudFront URL (HTTPS) - **Use this one!**

## Updating Your Website

After making changes to `index.html`:

```bash
terraform apply
```

Terraform will detect the change and update the S3 object.

### Clear CloudFront Cache (if needed)

```bash
aws cloudfront create-invalidation \
  --distribution-id YOUR_DISTRIBUTION_ID \
  --paths "/*"
```

Or use Terraform:

```bash
terraform taint aws_cloudfront_distribution.website
terraform apply
```

## Destroying Resources

To remove all AWS resources:

```bash
terraform destroy
```

Type `yes` when prompted.

## Cost Estimate

- **S3 Storage**: ~$0.023/GB/month (your site is probably < $0.01/month)
- **CloudFront**: Free tier includes 1TB data transfer/month
- **Total**: Essentially free for a personal portfolio

## Troubleshooting

### Bucket name already taken
Change the `bucket_name` variable to something unique.

### CloudFront takes time to deploy
CloudFront distributions take 15-20 minutes to fully deploy. Be patient!

### Website not updating
Clear CloudFront cache or wait for TTL to expire (default: 1 hour).

## File Structure

```
.
├── index.html           # Your website
└── terraform/
    ├── main.tf         # Main infrastructure
    ├── variables.tf    # Configuration variables
    ├── outputs.tf      # Output values
    └── .gitignore      # Git ignore file
```
