{ configs, ... }: {

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  time.timeZone = "${configs.timzone}";

  system.stateVersion = "${configs.stateVersion}";
}
