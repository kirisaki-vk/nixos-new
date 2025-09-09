{ inputs, pkgs, config, ... }:

{
  programs.hyprpanel = {
    enable = true;

    settings = {
      bar = {
        network.truncation = true;
        network.truncation_size = 11;
        launcher.autoDetectIcon = true;
        clock.format = "%a %b %d  %I:%M %p";

        workspaces = {
          show_icons = false;
          show_numbered = false;
          showWsIcons = true;
          numbered_active_indicator = "highlight";
          showApplicationIcons = false;

          workspaceIconMap = {
            "1" = "一";
            "2" = "二";
            "3" = "三";
            "4" = "四";
            "5" = "五";
            "6" = "六";
            "7" = "七";
            "8" = "八";
            "9" = "九";
            "10" = "十";
          };
        };

        layouts = {
          "*" = {
            left = [ "dashboard" "workspaces" "windowtitle" "media" "cava" ];
            middle = [ "clock" "weather" ];
            right = [
              "cpu"
              "ram"
              "volume"
              "network"
              "bluetooth"
              "battery"
              "systray"
              "notifications"
              "power"
            ];
          };
        };

        customModules = {
          cava = {
            showActiveOnly = true;
            showIcon = false;
            stereo = false;
            icon = "";
          };

          weather.unit = "metric";
        };

      };

      menus = {
        clock = {
          time = { hideSeconds = true; };

          weather = {
            unit = "metric";
            key = "b91f675c97d4430d8d4134736250901";
          };
        };

        dashboard = {
          directories.enabled = false;
          stats.enable_gpu = true;
        };

        media = {
          displayTime = true;
          displayTimeTooltip = true;
        };
      };

      theme = {
        bar = {
          transparent = true;
          menus.popover.scaling = 60;
          buttons.modules = {
            power = {
              enableBorder = true;
              spacing = "0em";
            };
          };
        };

        font = {
          name = "Adwaita Sans";
          label = "Adwaita Sans";
          size = "11px";
        };
      };
    };
  };
}
