#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
SECRETS_FILE="${AMPUL_SECRETS_FILE:-${SCRIPT_DIR}/secrets.json}"

if [[ $# -lt 1 ]]; then
    echo "Usage: $(basename "$0") <script> [args...]" >&2
    exit 1
fi

if ! command -v jq >/dev/null 2>&1; then
    echo "Error: jq is required to read ${SECRETS_FILE}" >&2
    exit 1
fi

if [[ ! -f "$SECRETS_FILE" ]]; then
    echo "Error: secrets file not found: ${SECRETS_FILE}" >&2
    echo "Copy secrets.json.example to secrets.json and fill in your values." >&2
    exit 1
fi

# Read credentials from JSON (swap these jq lines for `secret-tool lookup ...`
# when moving to GNOME Keyring, similar to vdirsyncer/wrapper.sh)
DEVICE_ID="$(jq -er '.device_id' "$SECRETS_FILE")"
IP="$(jq -er '.ip' "$SECRETS_FILE")"
LOCAL_KEY="$(jq -er '.local_key' "$SECRETS_FILE")"
VERSION="$(jq -er '.version' "$SECRETS_FILE")"

if [[ -z "$DEVICE_ID" || -z "$IP" || -z "$LOCAL_KEY" || -z "$VERSION" ]]; then
    echo "Error: missing required field(s) in ${SECRETS_FILE}" >&2
    exit 1
fi

export AMPUL_DEVICE_ID="$DEVICE_ID"
export AMPUL_IP="$IP"
export AMPUL_LOCAL_KEY="$LOCAL_KEY"
export AMPUL_VERSION="$VERSION"

exec "$@"
