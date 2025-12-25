rg_parent = {
  "rg1" = {
    rg_name  = "rg-1"
    location = "Central India"
  }
  "rg2" = {
    rg_name  = "rg-2"
    location = "East US"
  }
}

nsg_parent = {
  "nsg1" = {
    nsg_name = "nsg-1"
    location = "Central India"
    rg_name  = "rg-1"
    tags = {
      environment = "dev"
      owner       = "team-a"
    }
    sec_rule = {
      "rule1" = {
        sec_rule_name = "allow-ssh"
        priority      = 100
        direction     = "Inbound"
        access        = "Allow"
        protocol      = "Tcp"
        spr           = "*"
        dpr           = "*"
        sap           = "22"
        dap           = "22"
      }

    }
  }
}
vnet_parent = {
  "vnet1" = {
    vnet_name     = "vnet-1"
    location      = "Central India"
    rg_name       = "rg-1"
    address_space = ["10.0.0.0/16"]
  }
}

subnet_parent = {
  "subnet1" = {
    subnet_name    = "subnet-1"
    vnet_name      = "vnet-1"
    rg_name        = "rg-1"
    address_prefixes = ["10.0.1.0/24"]
  }
}
nic_parent = {
  "nic1" = {
    nic_name    = "nic-1"
    location    = "Central India"
    rg_name     = "rg-1"
    subnetdatname = "subnet-1"
    virtual_network_name = "vnet-1"
    pipdataname = "pip-1"
    ip_configuration = {
      "ipconfig1" = {
        ip_name      = "ipconfig-1"
        pip_allocation = "Dynamic"
      }
    }
  }
  nic2 = {
    nic_name    = "nic-2"
    location    = "Central India"
    rg_name     = "rg-1"
    subnetdatname = "subnet-1"
    virtual_network_name = "vnet-1"
    pipdataname = "pip-2"
    ip_configuration = {
      "ipconfig2" = {
        ip_name      = "ipconfig-2"
        pip_allocation = "Dynamic"
      }
    }
  }
}

pip_parent = {
  "pip1" = {
    pip_name          = "pip-1"
    location          = "Central India"
    rg_name           = "rg-1"
    allocation_method = "Dynamic"
  }
  pip2 = {
    pip_name          = "pip-2"
    location          = "Central India"
    rg_name           = "rg-1"
    allocation_method = "Dynamic"
  }
}

vm_parent = {
  "vm1" = {
    vm_name         = "vm-1"
    location        = "Central India"
    rg_name         = "rg-1"
    size          = "Standard_B1s"
    admin_username  = "azureuser"
    admin_password  = "P@ssword1234"
    nicdata_name   = "nic-1"
  }
  "vm2" = {
    vm_name         = "vm-2"
    location        = "Central India"
    rg_name         = "rg-1"
    size          = "Standard_B1s"
    admin_username  = "azureuser"
    admin_password  = "P@ssword1234"
    nicdata_name   = "nic-2"
  }
}

storage_parent = {
  "storage1" = {
    storage_name             = "storageacct1"
    location                 = "Central India"
    rg_name                  = "rg-1"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    tags = {
      Project = "Alpha"
      Owner   = "TeamA"
    } 
  }
}

server_parent = {
  "sqlserver1" = {
    server_name    = "sqlserver-1"
    location       = "Central India"
    rg_name        = "rg-1"
    administrator_login = "sqladmin"
    administrator_login_password = "P@ssword1234"
    version        = "12.0"
  }
}

db_parent = {
  "sqldb1" = {
    db_name                          = "sqldb-1"
    collation                       = "SQL_Latin1_General_CP1_CI_AS"
    license_type                    = "LicenseIncluded"
    max_size_gb                     = 2
    sku_name                        = "Basic"
    enclave_type                    = "VBS"
    msserverdata_name               = "sqlserver-1"
    rg_name                          = "rg-1"
    tags = {
      Engineer = "Ajay"
      Guide      = "Ashish"
    }
  }
}

