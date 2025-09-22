job "test" {
  group "test" {
    volume "ntnx-volume" {
      type            = "csi"
      source          = "test"
      attachment_mode = "file-system"
      access_mode     = "single-node-writer"
      mount_options {
        fs_type     = "ext4"
        mount_flags = ["noatime"]
      }
    }

    task "test" {
      driver = "docker"
      config {
        image        = "nginx"
        network_mode = "bridge"
      }
      env {
        MOUNT_PATH = "${NOMAD_ALLOC_DIR}/data"
      }
      volume_mount {
        volume      = "ntnx-volume"
        destination = "${NOMAD_ALLOC_DIR}/data"
      }
    }
  }
}