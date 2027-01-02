{ bind, lib, ... }:
let
  workspaceKeys = [
    "1"
    "2"
    "3"
    "4"
    "5"
    "6"
    "7"
    "8"
    "9"
    "0"
  ];

  workspaceBinds = lib.flatten (
    lib.imap0 (i: key: [
      (bind {
        key = ''mod .. " + ${key}"'';
        action = "hl.dsp.focus({ workspace = ${toString (i + 1)} })";
      })
      (bind {
        key = ''mod .. " + SHIFT + ${key}"'';
        action = "hl.dsp.window.move({ workspace = ${toString (i + 1)} })";
      })
    ]) workspaceKeys
  );
in
{
  wayland.windowManager.hyprland.settings.bind = [
    # Applications and session
    (bind {
      key = ''mod .. " + RETURN"'';
      action = "hl.dsp.exec_cmd(terminal)";
    })
    (bind {
      key = ''mod .. " + R"'';
      action = "hl.dsp.exec_cmd(launcher)";
    })
    (bind {
      key = ''mod .. " + Q"'';
      action = "hl.dsp.window.close()";
    })
    (bind {
      key = ''mod .. " + M"'';
      action = "hl.dsp.exit()";
    })

    # Focus movement
    (bind {
      key = ''mod .. " + left"'';
      action = ''hl.dsp.focus({ direction = "left" })'';
    })
    (bind {
      key = ''mod .. " + right"'';
      action = ''hl.dsp.focus({ direction = "right" })'';
    })
    (bind {
      key = ''mod .. " + up"'';
      action = ''hl.dsp.focus({ direction = "up" })'';
    })
    (bind {
      key = ''mod .. " + down"'';
      action = ''hl.dsp.focus({ direction = "down" })'';
    })

    # Move focused window
    (bind {
      key = ''mod .. " + SHIFT + left"'';
      action = ''hl.dsp.window.move({ direction = "left" })'';
    })
    (bind {
      key = ''mod .. " + SHIFT + right"'';
      action = ''hl.dsp.window.move({ direction = "right" })'';
    })
    (bind {
      key = ''mod .. " + SHIFT + up"'';
      action = ''hl.dsp.window.move({ direction = "up" })'';
    })
    (bind {
      key = ''mod .. " + SHIFT + down"'';
      action = ''hl.dsp.window.move({ direction = "down" })'';
    })

    # Window state and layout
    (bind {
      key = ''mod .. " + V"'';
      action = ''hl.dsp.window.float({ action = "toggle" })'';
    })
    (bind {
      key = ''mod .. " + F"'';
      action = ''hl.dsp.window.fullscreen({ action = "toggle" })'';
    })
    (bind {
      key = ''mod .. " + SHIFT + F"'';
      action = ''hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" })'';
    })
    (bind {
      key = ''mod .. " + P"'';
      action = "hl.dsp.window.pseudo()";
    })
    (bind {
      key = ''mod .. " + J"'';
      action = ''hl.dsp.layout("togglesplit")'';
    })

    # Scratchpad special workspace
    (bind {
      key = ''mod .. " + S"'';
      action = ''hl.dsp.workspace.toggle_special("magic")'';
    })
    (bind {
      key = ''mod .. " + SHIFT + S"'';
      action = ''hl.dsp.window.move({ workspace = "special:magic" })'';
    })

    # Audio keys
    (bind {
      key = ''"XF86AudioRaiseVolume"'';
      action = ''hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+")'';
      options = {
        locked = true;
        repeating = true;
      };
    })
    (bind {
      key = ''"XF86AudioLowerVolume"'';
      action = ''hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")'';
      options = {
        locked = true;
        repeating = true;
      };
    })
    (bind {
      key = ''"XF86AudioMute"'';
      action = ''hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")'';
      options = {
        locked = true;
        repeating = true;
      };
    })
    (bind {
      key = ''"XF86AudioMicMute"'';
      action = ''hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")'';
      options = {
        locked = true;
        repeating = true;
      };
    })
  ]
  ++ workspaceBinds;
}
