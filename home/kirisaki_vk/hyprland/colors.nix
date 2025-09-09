{ configs, libs, pkgs, ... }:
let colors = import ./catppuccin-colors.nix;
in {
  wayland.windowManager.hyprland.settings = {
    inherit colors;

    general = {
      "col.active_border" = "rgba($mauveAlphaff) rgba($mauveAlpha00) 45deg";
      "col.inactive_border" =
        "rgba($overlay2Alphaff) rgba($overlay2Alpha00) 45deg";
    };
  };
}
