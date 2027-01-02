{ theme, ... }:
{
  wayland.windowManager.hyprland.extraConfig = ''
    hl.on("hyprland.start", function()
      hl.exec_cmd("swaybg -c '${theme.bg}'")
    end)
  '';
}
