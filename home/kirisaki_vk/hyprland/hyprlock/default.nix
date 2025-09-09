{ pkgs, config, ... }:
let colors = import ../catppuccin-colors.nix;
in {
  programs.hyprlock = {
    enable = true;
    settings = {
      inherit colors;

      "$font" = "Adwaita Sans";

      general = {
        grace = 500;
        hide_cursor = true;
      };

      background = [{ path = "~/.nixos/home/kirisaki_vk/hyprland/hyprlock/rei.png"; }];

      input-field = [{
        dots = true;
        size = "250px, 40px";
        outline_thickness = 2;

        fade_on_empty = true;
        rounding = 15;
        font_familly = "$font";
        font_color = "$text";
        placeholder_text = "Input password ...";
        fail_text = "$PAMFAIL";
        dots_spacing = 0.3;

        outer_color = "$mauve";
        inner_color = "rgba($surface0AlphaAA)";

        position = "50, -80";
        halign = "left";
        valign = "center";
      }];

      label = [
        {
          font_family = "$font Bold";
          font_size = 90;
          color = "$mauve";
          text = "cmd[update:1000] date +'%l:%M %p'";
          position = "50, 50";
          halign = "left";
          valign = "center";
        }
        {
          font_family = "$font";
          font_size = 20;
          color = "$mauve";
          text = "cmd[update:1000] date +'%a. %d %b'";

          position = "60, 130";
          halign = "left";
          valign = "center";
        }
      ];
    };
  };
}
