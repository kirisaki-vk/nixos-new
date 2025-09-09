{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:

{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
    ./bluetooth-fix.nix
  ];

  boot.initrd.availableKernelModules = [
    "nvme"
    "xhci_pci"
    "ahci"
    "usb_storage"
    "usbhid"
    "sd_mod"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/20f2e8b3-4fbc-4db7-b7d8-ddcb0fd330af";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/17C4-848B";
    fsType = "vfat";
    options = [
      "fmask=0077"
      "dmask=0077"
    ];
  };

  fileSystems."/home/kirisaki_vk/Data" = {
    device = "dev/disk/by-uuid/8252C4B452C4AE6B";
    fsType = "ntfs-3g";
    options = [ "rw" "uid=1000"];
  };

  swapDevices = [
    { device = "/dev/disk/by-uuid/fefa6659-44f0-4d62-8351-2435647c6157"; }
  ];

  # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
  # (the default) this is the recommended approach. When using systemd-networkd it's
  # still possible to use this option, but it's recommended to use it in conjunction
  # with explicit per-interface declarations with `networking.interfaces.<interface>.useDHCP`.
  networking.useDHCP = lib.mkDefault true;
  # networking.interfaces.enp2s0.useDHCP = lib.mkDefault true;
  # networking.interfaces.wlp4s0.useDHCP = lib.mkDefault true;

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

  # Enable nvidia drivers
  hardware = {
    nvidia = {
      nvidiaSettings = true;
      open = true;
      modesetting.enable = true;
      powerManagement.enable = true;
    };

    graphics.enable = true;
    bluetooth.enable = true;
  };

  # Enable nvidia and amd
  services.xserver.videoDrivers = [ "nvidia" "amdgpu" ];
}
