module "name" {
    source = "../../../Resource_Group"
    rglax = var.rglax
}
module "name2" {
depends_on = [ module.name ]
 source = "../../../Virtual_Network"
 vnetlax=var.vnetlax  
}
module "name3" {
    depends_on = [ module.name,module.name2 ]
    source = "../../../Subnet"
    subnetlax=var.subnetlax
}
module "name4" {
    depends_on = [ module.name ]
    source = "../../../Public_IP"
    publicip=var.publicip
}
module "name5" {
    depends_on = [ module.name,module.name2,module.name3 ]
    source = "../../../NIC_VM"
    niclax = var.niclax
}
module "name6" {
    depends_on = [ module.name,module.name2,module.name3,module.name4,module.name5 ]
    source = "../../../Virtual_Machine"
    virtualmachine=var.virtualmachine
  
}
# module "name7" {
#     depends_on = [ module.name ]
# source = "../../../Key vault"
# keyvault=var.keyvault
# }