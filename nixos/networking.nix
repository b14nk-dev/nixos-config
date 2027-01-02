{ configs, ... }: {

  networking.hostName = "${configs.hostname}";

  networking.networkmanager.enable = true;
}
