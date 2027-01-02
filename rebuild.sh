set -e

ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
CORE="$ROOT/core.sh"

source "$CORE"

if [[ -e /etc/nixos/hardware-configuration.nix ]]; then
  sudo cp -f /etc/nixos/hardware-configuration.nix "$ROOT/nixos"
else
  error "No hardware-configuration.nix file found"
fi

sudo nixos-rebuild switch --flake "path:$ROOT"

# rm -fr "$ROOT/nixos/hardware-configuration.nix"
