set -e

ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
CORE="$ROOT/core.sh"
CONFIGS="$ROOT/configs.nix"
DISKO="$ROOT/extra/disko.nix"
CONFIGURATIONS="$ROOT/extra/configuration.nix"

source "$CORE"
mapfile -t devices < <(lsblk -dn -o NAME)

info "Partitioning and Mounting storage"
PS3="Select a device: "
select device in ${devices[@]}; do
  file_path="$CONFIGS"
  printf '{\n  device = "/dev/%s";\n}\n' "$device" >"$CONFIGS"
  break
done
nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --mode destroy,format,mount "$DISKO"
success "Partitioning and Mounting completed"

info "Loading Template Configuration"
nixos-generate-config --root /mnt
cp -f "$CONFIGURATIONS" "/mnt/etc/nixos/"
success "Loading Template Configuration completed"

info "Building Nixos with template configuration"
nixos-install
success "Building Nixos with template configuration success"

info "Setting user password"
nixos-enter --root /mnt -c "passwd b14nk"
success "Setting user password success"

info "Reboot now (recommended)"
