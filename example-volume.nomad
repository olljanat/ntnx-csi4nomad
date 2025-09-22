id        = "test"
name      = "csi-test"
namespace = "default"
type      = "csi"
plugin_id = "nutanix"

capacity_min = "50gib"
capacity_max = "50gib"

capability {
  access_mode     = "single-node-writer"
  attachment_mode = "file-system"
}

mount_options {
  fs_type     = "ext4"
  mount_flags = ["noatime"]
}

parameters {
  prismElementRef    = "00000000-0000-0000-0000-000000000000"
  hypervisorAttached = "ENABLED"
  flashMode          = "DISABLED"
  storageContainer   = "nomad-volumes"
  storageType        = "NutanixVolumes"
  volumeBindingMode  = "WaitForFirstConsumer"
}
