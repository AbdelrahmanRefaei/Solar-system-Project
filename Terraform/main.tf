module "iam" {
  source           = "./modules/IAM"
  name-prefix      = var.name-prefix
  tags = merge(
    var.tags, {
      Name = "${var.name-prefix}-iam"
    }
  )
}
module "EKS" {
  source                       = "./modules/EKS"
  cluster_name                 = var.cluster_name
  auth_mode                    = var.auth_mode
  node_pools                   = var.node_pools
  cluster_role_arn             = module.iam.eks_role_arn
  node_role_arn                = module.iam.node_role_arn
  github_actions_iam_user_arn = var.github_actions_iam_user_arn
  subnet_ids                   = module.VPC.private_subnet_ids
  public_access_cidrs          = var.public_access_cidrs
}
module "VPC" {
  source           = "./modules/VPC"
  pub_subnet_cidr  = var.pub_subnet_cidr
  priv_subnet_cidr = var.priv_subnet_cidr
  vpc_cidr         = var.vpc_cidr
  cluster_name=var.cluster_name


}
module "SG" {
  source      = "./modules/SG"
  vpc_id      = module.VPC.vpc_id
  ports       = var.ports
  cidr_rt     = var.cidr_rt
  name_prefix = var.name_prefix

}
