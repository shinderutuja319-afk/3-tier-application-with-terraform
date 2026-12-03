module "vpc" {
  source = "./modules/vpc"

  project_name          = var.project_name
  vpc_cidr              = var.vpc_cidr
  public_subnet_cidr    = var.public_subnet_cidr
  availability_zone     = var.availability_zone
  public_subnet_2_cidr  = var.public_subnet_2_cidr
  private_subnet_1_cidr = var.private_subnet_1_cidr
  private_subnet_2_cidr = var.private_subnet_2_cidr
  availability_zone_2   = var.availability_zone_2
}

module "security_groups" {
  source = "./modules/security-groups"

  project_name     = var.project_name
  vpc_id           = module.vpc.vpc_id
  allowed_cidr     = "0.0.0.0/0"
  allowed_ssh_cidr = "43.205.111.252/32"
}

module "ec2" {
  source = "./modules/ec2"

  project_name      = var.project_name
  subnet_id         = module.vpc.public_subnet_id
  security_group_id = module.security_groups.web_security_group_id
  instance_type     = "t3.micro"
}

module "iam" {
  source       = "./modules/iam"
  project_name = var.project_name
}
module "eks" {
  source = "./modules/eks"

  project_name = var.project_name

  cluster_role_arn = module.iam.eks_cluster_role_arn
  node_role_arn    = module.iam.eks_node_role_arn

  public_subnet_ids = [
    module.vpc.public_subnet_id,
    module.vpc.public_subnet_2_id
  ]

  private_subnet_ids = [
    module.vpc.private_subnet_1_id,
    module.vpc.private_subnet_2_id
  ]

  cluster_version = "1.37"

  cluster_endpoint_public_access_cidrs = var.cluster_endpoint_public_access_cidrs

  depends_on = [module.iam]
}

