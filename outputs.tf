output "iam_roles_info" {
  description = "Information about all IAM roles created including ARN, name, and tags."
  value = {
    for key, role in aws_iam_role.iam_role :
    key => {
      "role_arn" : role.arn,
      "role_name" : role.name,
      "tags" : role.tags_all,
    }
  }
}

output "iam_policies_info" {
  description = "Information about all IAM policies created including ARN and name."
  value = {
    for key, policy in aws_iam_policy.policy :
    key => {
      "policy_arn" : policy.arn,
      "policy_name" : policy.name,
    }
  }
}
