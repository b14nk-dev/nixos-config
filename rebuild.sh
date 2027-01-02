set -e

ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
CORE="$ROOT/core.sh"

source "$CORE"

if [[ -e /etc/nixos/hardware-configuration.nix ]]; then
  sudo cp /etc/nix/hardware-configuration.nix "$ROOT/nixos"
else
  error "No hardware-configuration.nix file found"
fi
