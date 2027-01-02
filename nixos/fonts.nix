{ pkgs, ... }: {
  fonts = {
    packages = with pkgs; [
      nerd-fonts.departure-mono
      nerd-fonts.proggy-clean-tt
    ];

    fontconfig.defaultFonts = {
      monospace = [ "DepartureMono Nerd Font Mono" ];
    };
  };
}
