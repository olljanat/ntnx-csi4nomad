job "csi-ntnx-controller" {
  type = "system"
  constraint {
    operator = "distinct_hosts"
    value = true
  }

  group "controller" {
    # count = 2
    task "csi-ntnx-controller" {
      driver = "docker"
      csi_plugin {
        id   = "nutanix"
        type = "controller"
      }
      config {
        image = "ghcr.io/olljanat/ntnx-csi4nomad:3.3.4"
        privileged = true
      }
      env {
        CSI_VOLUME_CATEGORIES="NomadCluster/demo;00000000-0000-0000-0000-000000000000"
        CSI_PLUGIN_TYPE="CONTROLLER_PLUGIN"
        CSI_SECRET_DIR="/secrets"
        CLUSTER_ID="00000000-0000-0000-0000-000000000000"
        PC_ID="00000000-0000-0000-0000-000000000000"
        NODE_IP="${attr.unique.network.ip-address}"
        NODE_ID="${attr.unique.hostname}"
      }
      template {
        data        = "10.10.10.100:9440:svc_ntnx_nomad-csi:P@ssw0rd!"
        destination = "${NOMAD_SECRETS_DIR}/key"
      }
      resources {
        cpu    = 200
        memory = 200
      }
    }
  }
}