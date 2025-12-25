variable "nsg_child" {
  type = map(object({
    nsg_name = string
    location = string
    rg_name = string
    tags = map(string)
    sec_rule = map(object({
      sec_rule_name = string
      priority = number
      direction = string
      access = string
      protocol = string
      spr = string
      dpr = string
      sap = string
      dap = string
    }))
  }))
}