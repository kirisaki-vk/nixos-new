{ config, lib, pkgs, ... }: {
  imports = [
    ./hyprpanel.nix
    ./general.nix
    ./colors.nix
    ./keybindings.nix
    ./env.nix
    ./animations.nix
    ./hypridle.nix
    ./hyprlock
    ./windowrules.nix
  ];

  wayland.windowManager.hyprland = {
    # Whether to enable Hyprland wayland compositor
    enable = true;

    # Whether to enable XWayland
    xwayland.enable = true;

    # Optional
    # Whether to enable hyprland-session.target on hyprland startup
    # systemd.enable = true;
    systemd.variables = [ "--all" ];
  };

  # XDG Portal settings
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [ xdg-desktop-portal-gtk ];
    config.common.default = "gtk";
  };

  services = { polkit-gnome.enable = true; };
}
