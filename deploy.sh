#!/usr/bin/env bash
# Deploy origin/master to the server. Push first; the server pulls from GitHub.
# Needs the "hiroba" host in ~/.ssh/config.
set -euo pipefail
ssh hiroba 'set -e
git -C /srv/src/chuni-resource-viewer fetch -q origin master
git -C /srv/src/chuni-resource-viewer reset -q --hard origin/master
cd /srv/infra && docker compose up -d --build chuni
echo "deployed $(git -C /srv/src/chuni-resource-viewer log --oneline -1)"'
