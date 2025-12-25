variable "nic_child" {
  type = map(object({
    nic_name = string 
    location = string
    rg_name = string
    subnetdatname = string
    virtual_network_name = string
    pipdataname = string
    ip_configuration = map(object({
      ip_name = string
    pip_allocation = string
    }
    ))})
  )
}