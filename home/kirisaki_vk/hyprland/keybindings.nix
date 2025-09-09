{ config, lib, pkgs, ... }: {
  wayland.windowManager.hyprland.settings = {
    "$mod" = "SUPER";
    "$term" = "kitty";
    "$editor" = "code";
    "$file" = "dolphin";
    "$browser" = "flatpak run app.zen_browser.zen";
    "$moveactivewindow" = ''
      grep -q "true" <<< $(hyprctl activewindow -j | jq -r .floating) && hyprctl dispatch moveactive'';

    bind = [
      "$mod, Q, killactive"
      "$mod, W, togglefloating, "
      "$mod, G, togglegroup, "
      "Alt, F11, fullscreen, "
      "$mod+Shift, F, fullscreen, 1"
      "$mod+Alt, L, exec, hyprlock"

      "$mod, H, movefocus, l"
      "$mod, L, movefocus, r"
      "$mod, K, movefocus, u"
      "$mod, J, movefocus, d"

      # Toggle focused window split
      "$mod, I, togglesplit"

      # Special worspace things
      "$mod+Shift, S, movetoworkspacesilent, special"
      "$mod, S, togglespecialworkspace"

      "$mod+Shift, W, exec, waypaper"

      ", PRINT, exec, hyprshot -m output" # Screenshot entire screen
      "$mod+Shift, PRINT, exec, hyprshot -m region --freeze" # Screenshot screen region
      "$mod, PRINT, exec, hyprshot -m window --freeze" # Screenshot a window

      # App launcher
      "$mod, Space, exec, vicinae"

      # Clipboard selector
      "$mod, V, exec, xdg-open vicinae://extensions/vicinae/clipboard/history"

      # Apps bindings
      "$mod, Return, exec, $term"
      "$mod, E, exec, $file"
      "$mod, C, exec, $editor"
      "$mod, F, exec, $browser"

      # Workspace keybindings
      "$mod, 1 , workspace,1"
      "$mod, 2 , workspace,2"
      "$mod, 3 , workspace,3"
      "$mod, 4 , workspace,4"
      "$mod, 5 , workspace,5"
      "$mod, 6 , workspace,6"
      "$mod, 7 , workspace,7"
      "$mod, 8 , workspace,8"
      "$mod, 9 , workspace,9"
      "$mod, 0, workspace,10"

      "$mod+Shift, 1 , movetoworkspace, 1"
      "$mod+Shift, 2 , movetoworkspace, 2"
      "$mod+Shift, 3 , movetoworkspace, 3"
      "$mod+Shift, 4 , movetoworkspace, 4"
      "$mod+Shift, 5 , movetoworkspace, 5"
      "$mod+Shift, 6 , movetoworkspace, 6"
      "$mod+Shift, 7 , movetoworkspace, 7"
      "$mod+Shift, 8 , movetoworkspace, 8"
      "$mod+Shift, 9 , movetoworkspace, 9"
      "$mod+Shift, 0, movetoworkspace, 10"

    ];

    binded = [
      "$mod+Shift, H, Move activewindow left, exec, $moveactivewindow -30 0 || hyprctl dispatch movewindow l"
      "$mod+Shift, L, Move activewindow right, exec, $moveactivewindow 30 0 || hyprctl dispatch movewindow r"
      "$mod+Shift, K, Move activewindow up, exec, $moveactivewindow  0 -30 || hyprctl dispatch movewindow u"
      "$mod+Shift, J, Move activewindow down, exec, $moveactivewindow 0 30 || hyprctl dispatch movewindow d"
    ];

    # Move / resize window with mouse
    bindm = [
      "$mod, mouse:272, movewindow"
      "$mod, mouse:273, resizewindow"
      "$mod, A, movewindow"
      "$mod, Z, resizewindow"
    ];

    # Fn keys bindings
    bindl = [
      # Audio control
      ", XF86AudioMute, exec, pamixer -t" # toggle audio mute
      ", XF86AudioMicMute, exec, pamixer --default-source -t" # toggle microphone mute

      # Media control
      ", XF86AudioPlay, exec, playerctl play-pause" # toggle between media play and pause
      ", XF86AudioPause, exec, playerctl play-pause" # toggle between media play and pause
      ", XF86AudioNext, exec, playerctl next" # media next
      ", XF86AudioPrev, exec, playerctl previous" # media previous
    ];

    bindel = [
      # Audio control
      ", XF86AudioLowerVolume, exec, pamixer -d 5" # decrease volume
      ", XF86AudioRaiseVolume, exec, pamixer -i 5" # increase volume

      # Brightness control
      ", XF86MonBrightnessUp, exec, brightnessctl s +5%" # increase brightness
      ", XF86MonBrightnessDown, exec, brightnessctl s 5%-" # decrease brightness
    ];
  };
}
