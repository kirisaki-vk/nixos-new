# This module is for fixing the bluetooth problem on my laptop when waking up from sleep
{ config, pkgs, ... }:

let
  toggleScript = pkgs.writeShellScriptBin "toggle-bluetooth" ''
    #!/bin/sh
    sleep 1
    if ${pkgs.bluez}/bin/bluetoothctl show | grep -q "Powered: yes"; then
      ${pkgs.bluez}/bin/bluetoothctl power off
      sleep 1
      ${pkgs.bluez}/bin/bluetoothctl power on
      ${pkgs.util-linux}/bin/logger "Bluetooth toggled after resume"
    else
      ${pkgs.util-linux}/bin/logger "Bluetooth was off, not toggling"
    fi
  '';
in
{
  environment.systemPackages = [ toggleScript ];

  systemd.services.toggle-bluetooth = {
    description = "Toggle Bluetooth after suspend";
    after = ["suspend.target"];
    wantedBy = ["suspend.target"];
    
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${toggleScript}/bin/toggle-bluetooth";
      User = "root";
    };
  };

  systemd.services.toggle-bluetooth-resume = {
    description = "Trigger Bluetooth toggle on resume";
    before = ["suspend.target"];
    wantedBy = ["suspend.target"];
    
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.coreutils}/bin/true";
      ExecStop = "${config.systemd.package}/bin/systemctl restart toggle-bluetooth.service";
    };
  };
}