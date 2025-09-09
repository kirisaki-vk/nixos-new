# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, inputs, ... }:

{
  imports = [ ./nix-ld.nix ./nh.nix ./sddm.nix ];

  boot = {
    loader = {
      efi.canTouchEfiVariables = true;
      timeout = 0;
      systemd-boot = {
        enable = true;
        consoleMode = "auto";
      };
    };

    # Enable silent-boot
    consoleLogLevel = 0;
    kernelParams = [ "quiet" "udev.log_level=3" ];
    initrd.verbose = false;

    # Plymouth boot animations
    plymouth = {
      enable = true;
      theme = "bgrt";
    };

    kernelPackages = pkgs.linuxPackages_latest;
    supportedFilesystems = [ "ntfs" ];
  };

  # Enable flakes in nixos
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  networking.hostName = "asus-tuf";
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Indian/Antananarivo";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  services = {
    # Configure keymap in X11
    xserver.xkb = {
      layout = "fr";
      variant = "us";
    };

    # Battery
    upower.enable = true;

    # Enable CUPS to print documents.
    printing.enable = true;
    flatpak.enable = true;
    # External drives detections
    gvfs.enable = true;
    udisks2.enable = true;
    # Enable sound with pipewire.
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      # If you want to use JACK applications, uncomment this
      jack.enable = true;

      # use the example session manager (no others are packaged yet so this is enabled by default,
      # no need to redefine it in your config for now)
      #media-session.enable = true;
    };

    power-profiles-daemon.enable = true;


    logind.settings.Login = {
      HandlePowerKey = "ignore";
    };
  };
  # Configure console keymap
  console.keyMap = "us";

  security.rtkit.enable = true;

  # Virtualization
  virtualisation = {
    containers.enable = true;

    podman = {
      enable = true;
      dockerCompat = true;
      defaultNetwork.settings = { dns_enabled = true; };
    };

    libvirtd = {
      enable = true;

      qemu = {
        package = pkgs.qemu_kvm;
        swtpm.enable = true;
        ovmf = {
          enable = false;
          packages = [
            (pkgs.OVMF.override {
              secureBoot = true;
              tpmSupport = true;
            }).fd
          ];
        };
      };
    };
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.kirisaki_vk = {
    isNormalUser = true;
    description = "Kirisaki_VK";
    extraGroups = [ "networkmanager" "wheel" "adbusers" "video" "gamemode" ];
    packages = with pkgs;
      [
        #  thunderbird
      ];
    shell = pkgs.zsh;
  };

  fonts = {
    packages = with pkgs;
      [
        noto-fonts
        noto-fonts-cjk-sans
        noto-fonts-emoji
        liberation_ttf
        adwaita-fonts
      ] ++ builtins.filter lib.attrsets.isDerivation
      (builtins.attrValues pkgs.nerd-fonts);

    fontconfig = {
      defaultFonts = { monospace = [ "JetBrainsMono Nerd Font" ]; };
    };

    # Fix fonts on flatpak apps (maybe)
    fontDir.enable = true;
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    #  wget
    nano
    nix-output-monitor
    wget
    nil
    nixd
    nixfmt-classic
    distrobox
    unzip
    wl-clipboard
    nixos-bgrt-plymouth
    protonup
    fbterm
    cachix
    dive
    podman-compose
    podman-tui
    ntfs3g
    kdePackages.qtstyleplugin-kvantum
  ];

  # Sudo config
  security.sudo = {
    enable = true;
    extraConfig = ''
      Defaults passprompt="  [%p] Password: "
      Defaults insults
      Defaults pwfeedback
    '';
  };
  security.pam.services.login.enableGnomeKeyring = true;

  programs = {
    rog-control-center = {
      enable = true;
      autoStart = true;
    };

    # Enable dconf for gtk apps
    dconf.enable = true;

    # Enable KDE connect
    kdeconnect.enable = true;

    # GAYMING
    steam = {
      enable = true;
      remotePlay.openFirewall =
        true; # Open ports in the firewall for Steam Remote Play
      dedicatedServer.openFirewall =
        true; # Open ports in the firewall for Source Dedicated Server
      localNetworkGameTransfers.openFirewall =
        true; # Open ports in the firewall for Steam Local Network Game Transfers
      gamescopeSession.enable = true;
    };

    gamescope = {
      enable = true;
      capSysNice = true;
    };

    gamemode.enable = true;

    # Direnv
    direnv.enable = true;

    # Enable virtualisation interface
    virt-manager.enable = true;

    # Enable adb commands
    adb.enable = true;

    zsh.enable = true;

    hyprland = {
      enable = true;
      withUWSM = true;
    };
    # Keyring GUI 
    seahorse.enable = true;
  };

  # Enable desktop portal for portal things
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = "gtk";
  };

  # IDK what is this but surely protonup things
  environment.sessionVariables = {
    STEAM_EXTRA_COMPAT_TOOLS_PATHS =
      "\${HOME}/.steam/root/compatibilitytools.d";

    # Optional, hint electron apps to use wayland:
    NIXOS_OZONE_WL = "1";
  };

  # Open ports in the firewall.
  networking.firewall = {
    allowedTCPPortRanges = [{
      from = 1714;
      to = 1764;
    }];
    allowedUDPPortRanges = [{
      from = 1714;
      to = 1764;
    }];
  };

  # Some XDG Settings 
  xdg = {
    mime.enable = true;
    menus.enable = true;
    icons.enable = true;
    sounds.enable = true;
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?
}
