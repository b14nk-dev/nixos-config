{
  inputs,
  configs,
  theme,
  lib,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.default ];
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {
      inherit inputs configs theme;
    }
    // import ../home/hyprland/lib.nix { inherit lib; };
    backupFileExtension = "backup";
    overwriteBackup = true;
    users.${configs.username} = ../home;
  };
}
