{
  wayland.windowManager.hyprland.settings.window_rule = [
    {
      name = "ignore-client-maximize";
      match = {
        class = ".*";
      };
      suppress_event = "maximize";
    }
  ];
}
