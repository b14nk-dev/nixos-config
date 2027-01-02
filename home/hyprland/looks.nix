{ theme, ... }: {
  wayland.windowManager.hyprland.settings.config = {
    general = {
      gaps_in = 2;
      gaps_out = 2;
      border_size = 1;
      layout = "tile";
      locale = "en_US";
      col = {
        active_border = theme.textMuted;
        inactive_border = theme.textDim;
      };
    };
    decoration = {
      active_opacity = 1;
      inactive_opacity = 1;
      fullscreen_opacity = 1;
      rounding = 0;

      blur = {
        enabled = false;
      };
      shadow = {
        enabled = false;
      };
    };
    dwindle = {
      preserve_split = true;
    };
    master = {
      new_status = "master";
    };

    input = {
      kb_layout = "us";
      touchpad = {
        natural_scroll = false;
      };
    };

    misc = {
      disable_hyprland_logo = true;
      force_default_wallpaper = true;
    };
  };
}
