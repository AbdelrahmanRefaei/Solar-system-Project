resource "aws_iam_role" "eks-cluster-role" {
  name = "eks-cluster-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "eks.amazonaws.com"
        }
        Action = [
          "sts:AssumeRole",
          "sts:TagSession"
        ]
      }
    ]
  })
  tags = merge(
    var.tags,
    {
      Name = "${var.name-prefix}-eks-role"
    }
  )
}

resource "aws_iam_role_policy" "eks-cluster-role-policy" {
  name   = "eks-cluster-role-policy"
  role   = aws_iam_role.eks-cluster-role.id
  policy = jsonencode(var.eks-role-policy)
}

resource "aws_iam_role" "Node-eks-policy" {
  name = "Node-eks-policy"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Action = [
          "sts:AssumeRole",
          "sts:TagSession"
        ]

      }
    ]
  })
  tags = merge(
    var.tags,
    {
      Name = "${var.name-prefix}-node-role"
    }
  )
}

resource "aws_iam_role_policy" "Node-eks-policy-inline" {
  name   = "Node-eks-policy-inline"
  role   = aws_iam_role.Node-eks-policy.id
  policy = jsonencode(var.node-role-policy)
}