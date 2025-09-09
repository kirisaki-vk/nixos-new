{ pkgs, config, ... }:

{
  wayland.windowManager.hyprland.settings = {
    env = [
      "HYPRCURSOR_THEME, macOS"
      "HYPRCURSOR_SIZE, 24"
    ];
  };
}