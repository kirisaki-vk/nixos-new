{ config, lib, pkgs, ... }: {
  wayland.windowManager.hyprland.settings = {
    # source = [
    #   "~/.nixos/kirisaki_vk/hyprland/autostart.conf"
    #   "~/.nixos/kirisaki_vk/hyprland/monitors.conf"
    # ];

    monitor = ", preferred, auto, 1";

    general = {
      gaps_in = 3;
      gaps_out = 8;
      border_size = 2;
      layout = "dwindle";
      resize_on_border = true;
    };

    decoration = {
      rounding = 10;

      blur = {
        enabled = true;
        size = 6;
        passes = 3;
        new_optimizations = true;
        ignore_opacity = true;
        xray = false;
        popups = 1;
      };
    };

    input = {
      kb_layout = "fr";
      kb_variant = "us";
      follow_mouse = 1;
      numlock_by_default = true;

      touchpad = {
        natural_scroll = false;
        disable_while_typing = true;
      };

      sensitivity = 0;
      force_no_accel = 0;
    };

    gestures = {
      workspace_swipe = true;
      workspace_swipe_fingers = 3;
    };

    dwindle = {
      pseudotile = true;
      preserve_split = true;
    };

    master = { new_status = "master"; };

    misc = {
      vrr = 0;
      disable_hyprland_logo = false;
      disable_splash_rendering = false;
      force_default_wallpaper = 0;
    };

    cursor = {
      no_hardware_cursors = 1;
    };

    xwayland = { force_zero_scaling = true; };

    workspace = [
      "1, defaultName:一"
      "2, defaultName:二"
      "3, defaultName:三"
      "4, defaultName:四"
      "5, defaultName:五"
      "6, defaultName:六"
      "7, defaultName:七"
      "8, defaultName:八"
      "9, defaultName:九"
      "10, defaultName:十"
    ];
  };
}