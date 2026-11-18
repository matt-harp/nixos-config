{
  config,
  desktopShell,
  inputs,
  pkgs,
  ...
}:
{
  imports = [ inputs.niri.homeModules.niri ];

  home.sessionVariables = {
    QT_QPA_PLATFORM = "wayland";
    QT_QPA_PLATFORMTHEME = "gtk3";
    SDL_VIDEODRIVER = "wayland";
    XDG_SESSION_TYPE = "wayland";
  };
  programs.niri = {
    enable = true;
    # Use the nixpkgs package, matching the session installed by the NixOS
    # module. The niri-flake package still expects libdisplay-info 0.2, which
    # current nixpkgs no longer provides.
    package = pkgs.niri;
    settings = {
      input.mouse.accel-speed = 1.0;
      gestures.hot-corners.enable = false;
      prefer-no-csd = true;

      clipboard.disable-primary = true; # disable mouse "primary" selection and paste with middle mouse

      layout = {
        focus-ring = {
          active = {
            color = "#74c7ec"; # mocha sapphire
          };
          inactive = {
            color = "#585b70"; # mocha surface2
          };
        };
        shadow.enable = true;
        struts.top = -8;
        background-color = "#2A52BE";
      };

      window-rules = [
        {
          geometry-corner-radius = {
            bottom-left = 6.0;
            bottom-right = 6.0;
            top-left = 6.0;
            top-right = 6.0;
          };
          clip-to-geometry = true;
        }
        {
          # Steam's notification toasts ("friend is now playing ...", achievement
          # unlocks, etc.) bypass the notification daemon and show up as floating
          # windows with a fixed "notificationtoasts_N_desktop" title (see the niri
          # wiki "Application Issues" page). Reposition them to the bottom-right
          # corner of the primary monitor and leave them unfocused.
          matches = [
            {
              app-id = "steam";
              title = "^notificationtoasts_[0-9]+_desktop$";
            }
          ];
          open-floating = true;
          open-focused = false;
          # DP-3 is the primary monitor (marked <primary>yes</primary> in
          # ~/.config/monitors.xml). See `niri msg outputs` for the current names.
          open-on-output = "DP-3";
          default-floating-position = {
            x = 16;
            y = 16;
            relative-to = "bottom-right";
          };
        }
      ];

      binds =
        with config.lib.niri.actions;
        let
          sh = spawn "sh" "-c";
        in
        {
          "XF86AudioPlay".action = sh "playerctl -p spotify play-pause";
          "XF86AudioNext".action = sh "playerctl -p spotify next";
          "XF86AudioPrev".action = sh "playerctl -p spotify previous";
          "XF86AudioMute".action = sh "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
          "Shift+XF86AudioMute".action = sh "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";

          "Mod+Shift+S".action = sh "niri msg action screenshot";
          "Print".action = sh "niri msg action screenshot-screen";
          "Mod+Print".action = sh "niri msg action screenshot-window";

          "Mod+T".action = spawn "kitty";
          "Mod+Space".action =
            if desktopShell == "dux" then sh "dms ipc call spotlight toggle" else spawn "fuzzel";

          "Mod+Shift+E".action = quit;
          "Mod+Q".action = close-window;

          # Focus
          "Mod+Left".action = focus-column-left;
          "Mod+Down".action = focus-window-down;
          "Mod+Up".action = focus-window-up;
          "Mod+Right".action = focus-column-right;
          "Mod+H".action = focus-column-left;
          "Mod+J".action = focus-window-down;
          "Mod+K".action = focus-window-up;
          "Mod+L".action = focus-column-right;

          # Movement (within workspace)
          "Mod+Ctrl+Left".action = move-column-left;
          "Mod+Ctrl+Down".action = move-window-down;
          "Mod+Ctrl+Up".action = move-window-up;
          "Mod+Ctrl+Right".action = move-column-right;
          "Mod+Ctrl+H".action = move-column-left;
          "Mod+Ctrl+J".action = move-window-down;
          "Mod+Ctrl+K".action = move-window-up;
          "Mod+Ctrl+L".action = move-column-right;

          "Mod+Home".action = focus-column-first;
          "Mod+End".action = focus-column-last;
          "Mod+Ctrl+Home".action = move-column-to-first;
          "Mod+Ctrl+End".action = move-column-to-last;

          "Mod+Shift+Left".action = focus-monitor-left;
          "Mod+Shift+Down".action = focus-monitor-down;
          "Mod+Shift+Up".action = focus-monitor-up;
          "Mod+Shift+Right".action = focus-monitor-right;
          "Mod+Shift+H".action = focus-monitor-left;
          "Mod+Shift+J".action = focus-monitor-down;
          "Mod+Shift+K".action = focus-monitor-up;
          "Mod+Shift+L".action = focus-monitor-right;

          "Mod+Shift+Ctrl+Left".action = move-column-to-monitor-left;
          "Mod+Shift+Ctrl+Down".action = move-column-to-monitor-down;
          "Mod+Shift+Ctrl+Up".action = move-column-to-monitor-up;
          "Mod+Shift+Ctrl+Right".action = move-column-to-monitor-right;
          "Mod+Shift+Ctrl+H".action = move-column-to-monitor-left;
          "Mod+Shift+Ctrl+J".action = move-column-to-monitor-down;
          "Mod+Shift+Ctrl+K".action = move-column-to-monitor-up;
          "Mod+Shift+Ctrl+L".action = move-column-to-monitor-right;

          "Mod+Page_Down".action = focus-workspace-down;
          "Mod+Page_Up".action = focus-workspace-up;
          "Mod+U".action = focus-workspace-down;
          "Mod+I".action = focus-workspace-up;
          "Mod+Ctrl+Page_Down".action = move-column-to-workspace-down;
          "Mod+Ctrl+Page_Up".action = move-column-to-workspace-up;
          "Mod+Ctrl+U".action = move-column-to-workspace-down;
          "Mod+Ctrl+I".action = move-column-to-workspace-up;

          "Mod+Shift+Page_Down".action = move-workspace-down;
          "Mod+Shift+Page_Up".action = move-workspace-up;
          "Mod+Shift+I".action = move-workspace-down;
          "Mod+Shift+U".action = move-workspace-up;

          "Mod+WheelScrollDown" = {
            cooldown-ms = 150;
            action = focus-workspace-down;
          };
          "Mod+WheelScrollUp" = {
            cooldown-ms = 150;
            action = focus-workspace-up;
          };
          "Mod+Ctrl+WheelScrollDown" = {
            cooldown-ms = 150;
            action = move-column-to-workspace-down;
          };
          "Mod+Ctrl+WheelScrollUp" = {
            cooldown-ms = 150;
            action = move-column-to-workspace-up;
          };

          "Mod+Shift+WheelScrollDown".action = focus-column-right;
          "Mod+Shift+WheelScrollUp".action = focus-column-left;
          "Mod+Ctrl+Shift+WheelScrollDown".action = move-column-right;
          "Mod+Ctrl+Shift+WheelScrollUp".action = move-column-left;

          "Mod+BracketLeft".action = consume-or-expel-window-left;
          "Mod+BracketRight".action = consume-or-expel-window-right;

          "Mod+Comma".action = consume-window-into-column;
          "Mod+Period".action = expel-window-from-column;

          "Mod+R".action = switch-preset-column-width;
          "Mod+Shift+R".action = switch-preset-window-height;
          "Mod+Ctrl+R".action = reset-window-height;
          "Mod+F".action = maximize-column;
          "Mod+Shift+F".action = fullscreen-window;

          "Mod+Ctrl+F".action = expand-column-to-available-width;

          "Mod+C".action = center-column;
          "Mod+Ctrl+C".action = center-visible-columns;

          "Mod+Minus".action = set-column-width "-10%";
          "Mod+Equal".action = set-column-width "+10%";
          "Mod+Shift+Minus".action = set-window-height "-10%";
          "Mod+Shift+Equal".action = set-window-height "+10%";

          "Mod+Shift+P".action = power-off-monitors;
        };
    };

  };

  services.playerctld.enable = true;

  programs.fuzzel = {
    enable = desktopShell == "waybar";
    settings = {
      main.launch-prefix = "niri msg action spawn --";
      main.terminal = "kitty";
      colors = {
        background = "313244ff";
        text = "cdd6f4ff";
        input = "ffffffff";
        match = "cdd6f4ff";
        selection = "89b4faff";
        selection-text = "11111bff";
        selection-match = "11111bff";
        border = "89b4faff";
      };
    };
  };

  programs.kitty = {
    enable = true;
    themeFile = "Catppuccin-Mocha";
  };

  home.pointerCursor = {
    enable = true;
    name = "phinger-cursors-light";
    package = pkgs.phinger-cursors;
    size = 32; # 24 32 48 64 96 128
    gtk.enable = true;
  };
}
