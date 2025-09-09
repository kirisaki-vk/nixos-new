{ pkgs, config, lib, inputs, ... }: {
  home-manager = {
    extraSpecialArgs = { inherit inputs; };
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "home-backup";
    users = { kirisaki_vk = ./kirisaki_vk; };
  };
}
