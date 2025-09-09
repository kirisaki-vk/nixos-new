{ pkgs, config, lib, ... }: {
  home.packages = with pkgs; [
    (catppuccin-gtk.override { variant = "mocha"; })
    catppuccin-qt5ct
    kdePackages.qt6ct
    libsForQt5.qt5ct
  ];

  xdg.configFile = {
    "gtk-4.0/assets".source =
      "${config.gtk.theme.package}/share/themes/${config.gtk.theme.name}/gtk-4.0/assets";
    "gtk-4.0/gtk.css".source =
      "${config.gtk.theme.package}/share/themes/${config.gtk.theme.name}/gtk-4.0/gtk.css";
    "gtk-4.0/gtk-dark.css".source =
      "${config.gtk.theme.package}/share/themes/${config.gtk.theme.name}/gtk-4.0/gtk-dark.css";
  };

  # GTK apps style
  gtk = {
    enable = true;
    font = {
      name = "Adwaita Sans";
      size = 11;
    };
    iconTheme = {
      package = pkgs.papirus-icon-theme;
      name = "Papirus-Dark";
    };

    theme = {
      package = (pkgs.catppuccin-gtk.override {
        accents = [ "mauve" ];
        size = "standard";
        variant = "mocha";
      });
      name = "catppuccin-mocha-mauve-standard";
    };
  };

  qt = {
    enable = true;
    style.name = "qt6ct";
    platformTheme.name = "qt6ct";
  };
}
