terraform {
  backend "s3" {
    bucket         = "idongesit-bassey-tf-state-2026" 
    key            = "environment/terraform.tfstate"
    region         = "us-east-1"
    # Essential for team security:
    encrypt        = true
    # Essential for team safety (requires a DynamoDB table):
    dynamodb_table = "terraform-lock-table" 
  }
}