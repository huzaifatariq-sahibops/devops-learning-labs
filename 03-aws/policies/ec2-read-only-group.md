# Least privilege with IAM: a read-only EC2 group

1. IAM > User groups > Create group `DevOpsReadOnly`, attach the AWS managed policy `AmazonEC2ReadOnlyAccess`.
2. IAM > Users > Create user `devops_user1` with console access, add it to the group (permissions come from the group, never attached to the user directly).
3. Sign in as `devops_user1` with the account's IAM sign-in URL.
4. Test: listing instances works; launching or stopping an instance fails with `UnauthorizedOperation`.

Same idea on the CLI:

```bash
aws iam create-group --group-name DevOpsReadOnly
aws iam attach-group-policy --group-name DevOpsReadOnly \
  --policy-arn arn:aws:iam::aws:policy/AmazonEC2ReadOnlyAccess
aws iam create-user --user-name devops_user1
aws iam add-user-to-group --group-name DevOpsReadOnly --user-name devops_user1
```

Linux and AWS follow the same rule: give the smallest access that does the job (`chmod 600` on a key file, read-only policy for someone who only needs to look).
