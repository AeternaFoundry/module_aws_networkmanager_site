resource "aws_networkmanager_site" "networkmanager_sites" {
  for_each = var.networkmanager_sites

  global_network_id = each.value.global_network_id
  description       = each.value.description
  tags              = each.value.tags
  tags_all          = each.value.tags_all

  dynamic "location" {
    for_each = each.value.location != null ? [each.value.location] : []
    content {
      address   = location.value.address
      latitude  = location.value.latitude
      longitude = location.value.longitude
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

