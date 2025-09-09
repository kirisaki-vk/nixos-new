{
  programs.kitty = {
    enable = true;
    font.size = 10;
    font.name = "Iosevka Nerd Font";

    settings = {
      background_opacity = "0.9";
      disable_ligatures = "never";
      cursor_trail = 1;

      confirm_os_window_close = 0;

      window_margin_width = 15;

      tab_bar_min_tabs = 1;
      tab_bar_edge = "bottom";
      tab_bar_style = "powerline";
      tab_powerline_style = "slanted";
      tab_title_template = "{title}{' :{}:'.format(num_windows) if num_windows > 1 else ''}";
    };

    themeFile = "Catppuccin-Mocha";
  };
}