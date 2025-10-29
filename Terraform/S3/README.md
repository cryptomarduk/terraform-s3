# Terraform AWS S3 Static Website Module

This Terraform module creates a secure, versioned, and optionally publicly accessible AWS S3 bucket configured for static website hosting. Ideal for hosting simple websites or frontend assets like single-page applications.

---

## 📦 Features

- ✅ S3 bucket creation with custom name
- 🌐 Static website hosting enabled (`index.html`, `error.html`)
- 🔐 Server-side encryption (AES-256)
- 🕓 Bucket versioning support
- 📄 Optional access logging
- 🌍 Public access with configurable bucket policy

---

## 📁 File Structure

S3/
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
└── README.md


---

## 🔧 Usage

```hcl
module "s3_static_website" {
  source = "./S3"

  bucket_name     = "my-awesome-site-bucket"
  aws_region      = "us-east-1"
  website_index   = "index.html"
  website_error   = "error.html"
  force_destroy   = true

  enable_versioning = true

  enable_logging   = true
  logging_bucket   = "my-logging-bucket"
  logging_prefix   = "access-logs/"
}
