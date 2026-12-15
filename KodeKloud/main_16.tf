resource "aws_iam_policy" "iampolicy_kirsty" {
  name = "iampolicy_kirsty"
  policy = <<EOF
    {
        "Version": "2012-10-17",
        "Statement": [
            {
            "Sid": "EC2ReadOnlyAccess",
            "Effect": "Allow",
            "Action": [
                "ec2:Describe*"
            ],
            "Resource": "*"
            }
        ]
    }
  EOF
}