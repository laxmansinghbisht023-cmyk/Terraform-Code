rglax ={
    rglax1={
        name="rg-prepod12323"
        location =  "westus"
    }
    rglax2={
         name="rg-prepod2"
        location =  "westus"
    }
}
vnetlax={
    vnetlax1={
       name="vnet-prepod1"
       location="westus"
       resource_group_name = "rg-prepod123"
       location="westus"
       address_space    =  ["10.0.0.0/16"] 
    }
        vnetlax2={
       name="vnet-prepod2"
       location="westus"
       resource_group_name = "rg-prepod2"
       location="westus"
       address_space    =  ["100.0.0.0/16"] 

    }
}
subnetlax={
    subnetlax1={
        name    =   "FrontEndSubnet"
        resource_group_name="rg-prepod123"
        virtual_network_name    =   "vnet-prepod1"
        address_prefixes=["10.0.2.0/24"]
    }
    subnetlax2={
        name    =   "BackEndSubnet"
        resource_group_name="rg-prepod123"
        virtual_network_name    =   "vnet-prepod1"
        address_prefixes=["10.0.1.0/24"]
    }
}
publicip={
    publicip1={
        name                = "PublicIp1"
  resource_group_name = "rg-prepod123"
  location            = "westus"
  allocation_method   = "Static"

    }
    publicip2={
             name                = "PublicIp2"
  resource_group_name = "rg-prepod123"
  location            = "westus"
  allocation_method   = "Static"

    }
}
niclax={
    niclax1={
        name="niclax-prepod1"
        location ="westus"
        resource_group_name="rg-prepod123"
        virtual_network_name="vnet-prepod1"
        ip_configuration_name="Testip1"
        private_ip_address_allocation="Standard"
        subnet_name="FrontEndSubnet"
        public_name =   "PublicIp1"
    }
    niclax2 = {
        name="niclax-prepod2"
        location ="westus"
        resource_group_name="rg-prepod123"
        virtual_network_name="vnet-prepod1"
         ip_configuration_name="Testip2"
        private_ip_address_allocation="Standard"
         subnet_name="BackEndSubnet"
        public_name =   "PublicIp2"
    }
}

virtualmachine = {
    virtualmachine1={
        vm_name =   "linuxvmlax1"
        resource_group_name="rg-prepod123"
        virtual_network_name="vnet-prepod1"
        subnet_name="FrontEndSubnet"
        nic_name="niclax-prepod1"
        location="westus"
        size ="Standard_D2s_v3"
        admin_username  =   "linuxvm1"
        admin_password= "Lachhu@1234"
        disable_password_authentication=false

    }
virtualmachine2={
    
        vm_name =   "linuxvmlax2"
        resource_group_name="rg-prepod123"
        location="westus"
        size ="Standard_D2s_v3"
        virtual_network_name="vnet-prepod1"
        subnet_name="BackEndSubnet"
        nic_name="niclax-prepod2"
        admin_username  =   "linuxvm2"
        admin_password= "Lachhu@1234"
        disable_password_authentication=false

}
}
# keyvault={
#     name_kv="kvlax123"
#     name_ks="kslax123"
#     resource_group_name="rg-prepod123"
#     location="westus"
#     sku_name="Standard"

# }
