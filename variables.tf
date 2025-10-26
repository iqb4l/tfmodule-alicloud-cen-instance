variable "cen_name" {
  type        = string
  description = "Name of the CEN instance"
}

variable "transit_router_name" {
  type        = string
  description = "Name of the transit router"
}

variable "tr_cidr" {
  type        = string
  description = "CIDR block for transit router"
}