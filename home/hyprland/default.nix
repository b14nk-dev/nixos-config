{ pkgs, ... }: {
  imports = [
    ./variables.nix
    ./binds.nix
    ./monitors.nix
    ./looks.nix
    ./autostart.nix
    ./rules.nix
  ];
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";

    package = null;
    portalPackage = null;

    systemd.enable = false;
  };
  home.packages = with pkgs; [
    kitty
    librewolf
    wofi
    swaybg
  ];
}
