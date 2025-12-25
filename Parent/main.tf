module "rg" {
  source   = "../Child/1RG"
  rg_child = var.rg_parent
}

module "nsg" {
  depends_on = [module.rg]
  source     = "../Child/2NSG"
  nsg_child  = var.nsg_parent
}

module "vnet" {
  depends_on = [module.nsg]
  source     = "../Child/3VNET"
  vnet_child = var.vnet_parent
}

module "subnet" {
  depends_on   = [module.vnet]
  source       = "../Child/4SUBNET"
  subnet_child = var.subnet_parent
}

module "nic" {
  depends_on = [module.subnet]
  source     = "../Child/5NIC"
  nic_child  = var.nic_parent
}

module "pip" {
  depends_on = [module.nic]
  source     = "../Child/6PIP"
  pip_child  = var.pip_parent
}

module "vm" {
  depends_on = [module.pip]
  source     = "../Child/7VM"
  vm_child   = var.vm_parent
}

module "storage" {
  depends_on    = [module.rg]
  source        = "../Child/8STORAGE"
  storage_child = var.storage_parent
}

module "sqlserver" {
  depends_on   = [module.rg]
  source       = "../Child/9SQLSERVER"
  server_child = var.server_parent
}

module "sqldatabase" {
  depends_on = [ module.sqlserver ]
  source   = "../Child/10SQLDATABASE"
  db_child = var.db_parent
}



