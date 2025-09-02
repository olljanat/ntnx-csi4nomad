#!/bin/sh
set -e

SERIAL_NUMBER=$(dmidecode -s system-serial-number | tr '[:upper:]' '[:lower:]')
cat > /var/run/config.json <<EOL
{
    "clusterID": "$CLUSTER_ID",
    "prismCentralId": "$PC_ID",
    "virtualMachineID": "$SERIAL_NUMBER"
}
EOL

echo -n $CSI_VOLUME_CATEGORIES > /var/run/csi_volume_categories

mkdir /etc/iscsi
echo "InitiatorName=iqn.2000-01.com.example:$NODE_IP" > /etc/iscsi/initiatorname.iscsi

/bin/ntnx-csi \
    --nodeid="$SERIAL_NUMBER" \
    --drivername=csi.nutanix.com \
    --endpoint=unix:///csi/csi.sock \
    --max-volumes-per-node=1000 \
    --nodeid=$NODE_ID
