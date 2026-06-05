output "iam_roles_info" {
  description = "Information about all IAM roles created."
  value       = module.iam.iam_roles_info
}

output "iam_policies_info" {
  description = "Information about all IAM policies created."
  value       = module.iam.iam_policies_info
}
