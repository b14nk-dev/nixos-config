{ configs, ... }: {
  home = {
    username = "${configs.username}";
    homeDirectory = "/home/${configs.username}";
    stateVersion = "${configs.stateVersion}";
  };

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };
}
