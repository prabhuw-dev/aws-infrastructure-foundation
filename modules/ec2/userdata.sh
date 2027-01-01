#!/bin/bash
exec > >(tee /var/log/user-data.log) 2>&1
set -e

export DEBIAN_FRONTEND=noninteractive

apt-get update -y
apt install -y apache2
systemctl enable --now apache2

cat > /var/www/html/index.html <<EOF
<p>Apache running on host $(hostname)</p>
<p>IP Address: $(hostname -I)</p>
EOF

systemctl restart apache2
