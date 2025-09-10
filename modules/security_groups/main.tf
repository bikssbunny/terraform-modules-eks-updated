resource "aws_security_group" "this" {
  for_each = var.security_groups

  name        = each.value.name
  description = each.value.description
  vpc_id      = var.vpc_id
  tags        = merge(var.tags, { Name = each.value.name })
}

resource "aws_security_group_rule" "ingress" {
  for_each = { for item in flatten([
    for sg_key, sg_config in var.security_groups : [
      for rule_key, rule_config in sg_config.ingress : {
        key               = "${sg_key}-ingress-${rule_key}"
        security_group_id = aws_security_group.this[sg_key].id
        config            = rule_config
      }
    ]
  ]) : item.key => item }

  type              = "ingress"
  security_group_id = each.value.security_group_id
  description       = each.value.config.description
  from_port         = each.value.config.from_port
  to_port           = each.value.config.to_port
  protocol          = each.value.config.protocol

  # --- Start of Fix ---
  # Only set 'self' to true if the config explicitly says so.
  # Otherwise, this argument is omitted (set to null).
  self = try(each.value.config.self, false) ? true : null

  # Only set 'cidr_blocks' if 'self' is not true. This makes the arguments
  # mutually exclusive, resolving the conflict.
  cidr_blocks = try(each.value.config.self, false) ? null : each.value.config.cidr_blocks
  # --- End of Fix ---
}

resource "aws_security_group_rule" "egress" {
  for_each = { for item in flatten([
    for sg_key, sg_config in var.security_groups : [
      for rule_key, rule_config in sg_config.egress : {
        key               = "${sg_key}-egress-${rule_key}"
        security_group_id = aws_security_group.this[sg_key].id
        config            = rule_config
      }
    ]
  ]) : item.key => item }

  type              = "egress"
  security_group_id = each.value.security_group_id
  description       = each.value.config.description
  from_port         = each.value.config.from_port
  to_port           = each.value.config.to_port
  protocol          = each.value.config.protocol

  # --- Start of Fix ---
  self        = try(each.value.config.self, false) ? true : null
  cidr_blocks = try(each.value.config.self, false) ? null : each.value.config.cidr_blocks
  # --- End of Fix ---
}

