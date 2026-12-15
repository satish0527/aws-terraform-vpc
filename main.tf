module "vpc" {
  source   = "./modules/vpc"
  project  = var.project
  vpc_cidr = var.vpc_cidr
}

module "security" {
  source  = "./modules/security"
  project = var.project
  vpc_id  = module.vpc.vpc_id
}

module "public_alb" {
  source          = "./modules/alb"
  name            = "${var.project}-public"
  internal        = false
  vpc_id          = module.vpc.vpc_id
  subnet_ids      = module.vpc.public_subnet_ids
  security_groups = [module.security.public_alb_sg_id]
  target_port     = 80
}

module "internal_alb" {
  source          = "./modules/alb"
  name            = "${var.project}-internal"
  internal        = true
  vpc_id          = module.vpc.vpc_id
  subnet_ids      = module.vpc.app_subnet_ids
  security_groups = [module.security.internal_alb_sg_id]
  target_port     = 8080
}

module "web_asg" {
  source              = "./modules/asg"
  name                = "${var.project}-web"
  subnet_ids          = module.vpc.public_subnet_ids
  security_groups     = [module.security.web_sg_id]
  target_group_arn    = module.public_alb.target_group_arn
  user_data_file      = "${path.root}/scripts/web.sh"
  instance_type       = var.instance_type
  associate_public_ip = true
}

module "app_asg" {
  source           = "./modules/asg"
  name             = "${var.project}-app"
  subnet_ids       = module.vpc.app_subnet_ids
  security_groups  = [module.security.app_sg_id]
  target_group_arn = module.internal_alb.target_group_arn
  user_data_file   = "${path.root}/scripts/app.sh"
  instance_type    = var.instance_type
}

module "rds" {
  source          = "./modules/rds"
  project         = var.project
  subnet_ids      = module.vpc.db_subnet_ids
  security_groups = [module.security.db_sg_id]
  db_username     = var.db_username
  db_password     = var.db_password
}
