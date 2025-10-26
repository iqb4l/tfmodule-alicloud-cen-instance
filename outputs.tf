output "cen_id" {
  description = "ID dari CEN Instance"
  value       = alicloud_cen_instance.cen.id
}

output "transit_router_id" {
  description = "ID dari Transit Router"
  value       = alicloud_cen_transit_router.tr.transit_router_id
}

output "route_table_id" {
  description = "ID dari Transit Router Route Table"
  value       = alicloud_cen_transit_router_route_table.tr_rt.transit_router_route_table_id
}

output "tr_cidr_id" {
  description = "ID dari Transit Router CIDR"
  value       = alicloud_cen_transit_router_cidr.tr_cidr.id
}