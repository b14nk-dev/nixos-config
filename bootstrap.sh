#!/bin/bash
set -e

ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
CONFIGS="$ROOT/configs.nix"
DISKO="$ROOT/extra/disko.nix"
CONFIGURATIONS="$ROOT/extra/configuration.nix"

mapfile -t devices < <(lsblk -dn -o NAME)

PS3="Select a device: "
select device in ${devices[@]}; do
  file_path="$CONFIGS"
  printf '{\n  device = "/dev/%s";\n}\n' "$device" >"$CONFIGS"
  break
done

# nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --mode destroy,format,mount "$DISKO"
#
# nixos-generate-config --root /mnt
#
# cp -f "$CONFIGURATIONS" "/etc/nixos/"
#
# nixos-install
#
# nixos-enter --root /mnt -c "passwd b14nk"
