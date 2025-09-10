resource "aws_vpc_endpoint" "s3_gateway" {
  count = try(var.vpc_endpoints.s3_gateway.enabled, false) ? 1 : 0

  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.${var.aws_region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [var.private_route_table_id]
  tags              = merge(var.tags, { Name = "${var.cluster_name}-s3-vpce" })
}

resource "aws_vpc_endpoint" "interface" {
  for_each = toset(try(var.vpc_endpoints.interface_services, []))

  vpc_id              = var.vpc_id
  service_name        = "com.amazonaws.${var.aws_region}.${each.key}"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  subnet_ids          = var.private_subnet_ids
  security_group_ids  = [var.endpoints_sg_id]
  tags                = merge(var.tags, { Name = "${var.cluster_name}-${each.key}-vpce" })
}