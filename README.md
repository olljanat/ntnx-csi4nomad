# Nutanix CSI plugin for HashiCorp Nomad
Nutanix CSI plugin does not officially support HashiCorp Nomad but feature request `FEAT-18233` exist in their backlog.

In these unofficial builds Nutanix CSI plugin is repackaged to container image which can be used in HashiCorp Nomad.

For maximum security only supported configuration is where:
* CSI plugin is configured communicating with Prim Central instead of Prism Element.
  * This is done to avoid security issues explained in [here](https://github.com/olljanat/ntnx-volume-plugin-proxy).
* Service account with least privilege configuration is used.
* Volume groups are mounted directly to Nutanix VMs instead of using iSCSI or Nutanix Files.
