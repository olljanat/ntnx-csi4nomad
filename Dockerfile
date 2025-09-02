ARG PLUGIN_VERSION=unknown
FROM nutanix/ntnx-csi:${PLUGIN_VERSION} AS source

FROM debian:bookworm-slim
RUN apt-get update \
    && apt-get install -y --no-install-recommends dmidecode \
    && rm -rf /var/lib/apt/lists/* \
    && rm -rf /etc/apt/sources.list.d/*

COPY --from=source /bin/ntnx-csi /bin/
COPY /entrypoint.sh /
COPY /init_config_data /var/run/

ENTRYPOINT ["/entrypoint.sh"]
