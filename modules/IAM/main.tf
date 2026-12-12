resource "aws_iam_role" "eks-cluster-role" {
  name               = "eks-cluster-role"
  assume_role_policy = jsonencode(var.eks-role-policy)

  tags = merge(
    var.tags,
    {
      Name = "${var.name-prefix}-eks-role"
    }
  )

}

resource "aws_iam_role" "Node-eks-policy" {
  name               = "Node-eks-policy"
  assume_role_policy = jsonencode(var.node-role-policy)

  tags = merge(
    var.tags,
    {
      Name = "${var.name-prefix}-node-role"
    }
  )
}

