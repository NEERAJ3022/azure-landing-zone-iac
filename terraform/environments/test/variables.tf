variable "tenant_id" {
  type = string
}

variable "location" {
  type    = string
  default = "centralindia"
}

variable "common_tags" {
  type = map(string)
}
