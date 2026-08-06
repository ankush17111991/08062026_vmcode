module "rg" {
  source = "../../child/rg"
  rgs    = var.rgs
}
variable "rgs" {}
module "vnet" {
  depends_on = [module.rg]
  source     = "../../child/vnet"
  vnets      = var.vnets
}
variable "vnets" {}

module "subnet" {
  source  = "../../child/subnet"
  subnets = var.subnets
}
variable "subnets" {}
module "vml" {
  depends_on = [module.subnet]
  source     = "../../child/vml"
  nics       = var.nics
}
variable "nics" {}
