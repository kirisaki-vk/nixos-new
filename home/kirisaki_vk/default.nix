{ pkgs, config, lib, inputs, ... }: {
  imports = [
    inputs.vicinae.homeManagerModules.default
    inputs.nixvim.homeModules.nixvim
    ./cava.nix
    ./fastfetch
    ./starship.nix
    ./zsh.nix
    ./nixvim
    ./hyprland
    ./kitty.nix
    ./theme.nix
  ];

  home.stateVersion = "25.11";

  home = {
    username = "kirisaki_vk";
    homeDirectory = "/home/kirisaki_vk";

    sessionPath = [ "$HOME/.local/bin" "$HOME/.spicetify" ];
    shellAliases = {
      rebuild = "nh os switch";
      update = "nh os switch --update";
      ff = "fastfetch";
      cd = "z";
    };

    pointerCursor = {
      package = pkgs.apple-cursor;
      name = "macOS";
      size = 24;
      gtk.enable = true;
    };

    packages = with pkgs; [
      vscode
      gh
      vlc
      vesktop
      (lutris.override {
        extraPkgs = pkgs: [
          wineWowPackages.waylandFull
          winetricks
          wine64
          protontricks
        ];
      })
      btop
      gnome-disk-utility
      protonup-qt
      fzf
      kdePackages.elisa
      jq
      mission-center
      swww
      blueman
      pavucontrol
      brightnessctl
      playerctl
      grim
      grimblast
      hyprshade
      parallel
      hyprshot
      waypaper
      hyprpicker
      pamixer
      kdePackages.dolphin
      kdePackages.kate
      kdePackages.kdenlive
      gcr
      gnome-software
      pgmodeler
    ];
  };

  programs = {
    # Enable all shells
    bash.enable = true;
    fish.enable = true;
    nushell.enable = true;

    # Enable direnv
    direnv.enable = true;

    obs-studio.enable = true;

    atuin.enable = true;
    zoxide.enable = true;
    git = {
      enable = true;
      userName = "kirisaki_vk";
      userEmail = "kirisaki.vk@gmail.com";
    };

    gpg.enable = true;
  };

  services = {
    vicinae.enable = true;

    gpg-agent = {
      enable = true;
      enableSshSupport = true;
      pinentry.package = pkgs.pinentry-qt;
    };
    gnome-keyring.enable = true;
  };

  programs.home-manager.enable = true;
}
