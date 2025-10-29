##############################
# S3 Static Website Variables
##############################

# Bucket adı (zorunlu)
variable "bucket_name" {
  description = "The name of the S3 bucket to create"
  type        = string
}

# S3 web sitesi ana sayfa dosyası
variable "website_index" {
  description = "The name of the index document for the S3 static website"
  type        = string
  default     = "index.html"
}

# Hata sayfası (404 vs.)
variable "website_error" {
  description = "The name of the error document for the S3 static website"
  type        = string
  default     = "error.html"
}

# S3 bucket silinirken içeriği zorla silinsin mi?
variable "force_destroy" {
  description = "Whether to forcefully destroy the S3 bucket even if it contains objects"
  type        = bool
  default     = false
}

# Versiyonlama aktif mi?
variable "enable_versioning" {
  description = "Whether to enable versioning on the S3 bucket"
  type        = bool
  default     = true
}

# Loglama aktif mi?
variable "enable_logging" {
  description = "Whether to enable server access logging for the S3 bucket"
  type        = bool
  default     = false
}

# Logging için hedef bucket adı
variable "logging_bucket" {
  description = "The name of the target bucket where logs should be stored"
  type        = string
  default     = null
}

# Log dosyalarının ön eki
variable "logging_prefix" {
  description = "Prefix for log object keys"
  type        = string
  default     = "logs/"
}

variable "aws_region" {
  description = "The AWS region to deploy resources into"
  type        = string
  default     = "us-east-1"
}
