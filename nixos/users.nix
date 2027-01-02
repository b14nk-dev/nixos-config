{ configs, pkgs, ... }: {

  programs.zsh.enable = true;

  users.users.${configs.username} = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
    ]; # Enable ‘sudo’ for the user.
    shell = pkgs.zsh;
  };
}
