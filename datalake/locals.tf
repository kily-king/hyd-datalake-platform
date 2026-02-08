#-------------------------------------------------------------------------------
# Local values for naming and tagging
#-------------------------------------------------------------------------------

locals {
  # Common name prefix for all data lake resources
  name_prefix = "${var.program}-${var.environment}-datalake"

  # Standard tags applied to all resources
  tags = {
    program     = var.program
    environment = var.environment
    managed_by  = "terraform"
  }
}
