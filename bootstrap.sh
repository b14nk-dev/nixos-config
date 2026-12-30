set -e

trap 'rm -fr /tmp/nixos' EXIT

sudo cp /etc/nixos/hardware-configuration.nix ./nixos/

if [[ $? -eq 0 ]]; then
  sudo nixos-rebuild switch --flake .
  rm -fr ./nixos/hardware-configuration.nix
fi

exit 0
