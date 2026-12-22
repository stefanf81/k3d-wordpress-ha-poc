#!/usr/bin/env bash
# Deletes the k3d cluster but keeps the WordPress and MariaDB volumes, so
# ./start.sh recreates the same site.
set -euo pipefail

# shellcheck source=lib.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib.sh"

require_commands docker k3d
require_docker

# Also switches kubectl back to the context that was current before
# ./start.sh, unless another was chosen since.
delete_cluster

cat <<EOF

Cluster deleted.
Preserved WordPress Docker volume: $WORDPRESS_SHARED_VOLUME
Preserved MariaDB Docker volume: $MARIADB_DATA_VOLUME
Run ./start.sh to recreate the cluster with the same data.
EOF
