{ configs, ... }: {

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  time.timeZone = "${configs.timezone}";

  system.stateVersion = "${configs.stateVersion}";

  programs.dconf.enable = true;
}
