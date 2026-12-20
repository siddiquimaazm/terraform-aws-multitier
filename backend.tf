# terraform {
#   backend "s3" {
#     bucket         = "your-terraform-state-bucket-ap-south-1"
#     key            = "multitier-aws/terraform.tfstate"
#     region         = "ap-south-1"
#     dynamodb_table = "terraform-state-lock"
#     encrypt        = true
#   }
# }
