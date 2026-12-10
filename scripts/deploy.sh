#!/usr/bin/env bash
#
# Deploys Spact by hand from this folder. Each app's own deploy script does
# the work (they also run from GitHub Actions on push):
#   linkedin-ai-frontend/deploy/deploy.sh
#   linkedin-ai-backend/deploy/deploy.sh
#
# Usage:
#   DEPLOY_SERVER=ubuntu@1.2.3.4 ./scripts/deploy.sh frontend|backend|all
# `all` deploys the backend first, then the frontend.

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
: "${DEPLOY_SERVER:?Set DEPLOY_SERVER, e.g. DEPLOY_SERVER=ubuntu@1.2.3.4 ./scripts/deploy.sh all}"

case "${1:-}" in
  frontend) "$ROOT_DIR/linkedin-ai-frontend/deploy/deploy.sh" ;;
  backend) "$ROOT_DIR/linkedin-ai-backend/deploy/deploy.sh" ;;
  all)
    "$ROOT_DIR/linkedin-ai-backend/deploy/deploy.sh"
    "$ROOT_DIR/linkedin-ai-frontend/deploy/deploy.sh"
    ;;
  *) echo "Usage: $0 frontend|backend|all" >&2; exit 1 ;;
esac
