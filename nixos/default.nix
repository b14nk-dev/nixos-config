{ ... }:
{
  imports = [
    ./core.nix
    ./boot.nix
    ./networking.nix
    ./packages.nix
    ./services.nix
    ./users.nix
    ./home-manager.nix
    ./hyprland.nix

    ./hardware-configuration.nix

  ];

  # NOTE: remove later
  fileSystems."/mnt/nixos-config" = {
    device = "host_nixos_config";
    fsType = "9p";
    options = [
      "trans=virtio"
      "version=9p2000.L"
      "nofail"
    ];
  };
}
