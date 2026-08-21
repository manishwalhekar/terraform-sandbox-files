data "aws_vpc" "default" {
  default = true
}

resource "aws_s3_bucket" "frontend" {
  for_each = {
    for name, config in var.applications :
    name => config
    if config.enabled
  }

  bucket = "${local.name_prefix}-${each.key}-frontend"

  tags = merge(
    local.common_tags,
    {
      Application = each.key
      Domain      = each.value.domain
    }
  )
}