# Create CEN Instance
resource "alicloud_cen_instance" "cen" {
  cen_instance_name = var.cen_name
}

# Create Transit Router
resource "alicloud_cen_transit_router" "tr" {
  cen_id              = alicloud_cen_instance.cen.id
  transit_router_name = var.transit_router_name
}

# Create Transit Router CIDR
resource "alicloud_cen_transit_router_cidr" "tr_cidr" {
  transit_router_id        = alicloud_cen_transit_router.tr.transit_router_id
  cidr                     = var.tr_cidr
  transit_router_cidr_name = "${var.transit_router_name}-cidr"
  publish_cidr_route       = true
}

# Create Transit Router Route Table
resource "alicloud_cen_transit_router_route_table" "tr_rt" {
  transit_router_id               = alicloud_cen_transit_router.tr.transit_router_id
  transit_router_route_table_name = "${var.transit_router_name}-route-table"
}