{ ... }:
{
  flake.homeModules."waybar" =
    { ... }:
    {
      programs.waybar = {
        enable = true;
        settings = {
          mainBar = {
            layer = "top";
            height = 38;
            spacing = 6;

            modules-left = [
              "mango/workspaces"
              "mango/layout"
            ];
            modules-right = [
              "wireplumber"
              "backlight"
              "network"
              "battery"
              "clock"
            ];

            "mango/workspaces" = {
              format = "{value}";
              current-only = true;
              on-click = "activate";
            };
            "mango/layout" = {
              format = "{symbol}";
              format-T = "tile";
              format-M = "monocle";
            };

            wireplumber = {
              format = "vol: {volume}%";
              format-muted = "{node_name} muted";
              max-length = 30;
              scroll-step = 5;
              on-click = "pavucontrol";
              on-click-right = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
            };
            backlight = {
              format = "light: {percent}%";
            };
            network = {
              format-wifi = "{essid}";
              format-disconnected = "disconnected";
            };
            battery = {
              format = "bat: {capacity}%";
            };
            clock = {
              format-alt = "{:%a, %d. %b  %H:%M}";
            };
          };
        };

        style = ''
          * {
            font-family: "ZedMono Nerd Font", sans-serif;
            font-size: 16px;
            min-height: 0;
          }

          /* Kanagawa Wave */
          window#waybar {
            background-color: rgba(31, 31, 40, 0.94);
            border-bottom: 2px solid #54546d;
            color: #dcd7ba;
          }

          button {
            border: none;
            border-radius: 0;
            box-shadow: none;
          }

          #workspaces button {
            padding: 4px 12px;
            color: #dcd7ba;
            background-color: transparent;
          }

          #workspaces button.active {
            background-color: #223249;
            box-shadow: inset 0 -2px #7e9cd8;
            color: #dcd7ba;
            font-weight: bold;
          }

          #workspaces button.urgent {
            background-color: #e82424;
            color: #dcd7ba;
          }

          #layout {
            padding: 4px 10px;
            color: #7e9cd8;
          }

          #wireplumber,
          #backlight,
          #network,
          #battery,
          #clock {
            padding: 4px 12px;
            color: #dcd7ba;
          }

          #wireplumber.muted {
            color: #727169;
          }

          #network.disconnected,
          #battery.critical:not(.charging) {
            color: #e82424;
          }

          #battery.charging,
          #battery.plugged {
            color: #98bb6c;
          }
        '';
      };
    };
}
