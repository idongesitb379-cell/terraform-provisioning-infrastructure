The Terraform state file  is used to track the current state of infrastructure. It maps the resources defined in your .tf files to the actual resources created in the cloud (e.g., AWS). This allows Terraform to know what to create, update, or delete.

Storing state locally is risky because:
Multiple team members may overwrite each other’s changes
No version control or locking mechanism
Risk of losing the file (which can break infrastructure tracking)
Sensitive data (like IDs or credentials) may be exposed

A remote backend stores the Terraform state file in a shared and secure location (like Amazon S3) instead of locally. It enables team
collaboration
State locking (using DynamoDB)
Better security and reliability