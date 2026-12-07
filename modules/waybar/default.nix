{ lib, ... }:
let
  hexDigits = {
    "0" = 0;
    "1" = 1;
    "2" = 2;
    "3" = 3;
    "4" = 4;
    "5" = 5;
    "6" = 6;
    "7" = 7;
    "8" = 8;
    "9" = 9;
    "a" = 10;
    "b" = 11;
    "c" = 12;
    "d" = 13;
    "e" = 14;
    "f" = 15;
  };

  hexByte =
    s:
    let
      lower = lib.toLower s;
    in
    16 * hexDigits.${builtins.substring 0 1 lower} + hexDigits.${builtins.substring 1 1 lower};

  toRgb =
    hex:
    let
      r = toString (hexByte (builtins.substring 0 2 hex));
      g = toString (hexByte (builtins.substring 2 2 hex));
      b = toString (hexByte (builtins.substring 4 2 hex));
    in
    "${r}, ${g}, ${b}";
in
{
  flake.homeModules."waybar" =
    { config, ... }:
    let
      palette = config.myHost.colorscheme.palette;
      cssRgba = color: alpha: "rgba(${toRgb palette.${color}}, ${toString alpha})";
    in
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
              "wlr/taskbar"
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
              hide-empty = true;
              on-click = "activate";
            };
            "mango/layout" = {
              format = "{symbol}";
            };
            "wlr/taskbar" = {
              format = "{name} {short_state}";
              tooltip-format = "{title} ({state})";
              active-only = true;
              bar-css-states = true;
              on-click = "activate";
              on-click-middle = "close";
              on-click-right = "maximize";
              rewrite = {
                "(.+) A" = "$1";
                "(.+) [A-Za-z]*M[A-Za-z]*" = "$1 [max]";
                "(.+) [A-Za-z]*F[A-Za-z]*" = "$1 [full]";
              };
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

          window#waybar {
            background-color: ${cssRgba "bg" "0.94"};
            border-bottom: 2px solid #${palette.border};
            color: #${palette.fg};
          }

          window#waybar.toplevel-maximized {
            border-bottom-color: #${palette.green};
          }

          button {
            border: none;
            border-radius: 0;
            box-shadow: none;
          }

          #workspaces button {
            padding: 4px 12px;
            color: #${palette.fg};
            background-color: transparent;
          }

          #workspaces button.active {
            background-color: #${palette.selection};
            box-shadow: inset 0 -2px #${palette.accent};
            color: #${palette.fg};
            font-weight: bold;
          }

          #workspaces button.urgent {
            background-color: #${palette.red};
            color: #${palette.fg};
          }

          #layout {
            padding: 4px 10px;
            color: #${palette.accent};
          }

          #taskbar button {
            padding: 4px 10px;
            color: #${palette.fg};
            background-color: transparent;
          }

          #taskbar button.maximized {
            color: #${palette.green};
            box-shadow: inset 0 -2px #${palette.green};
            font-weight: bold;
          }

          #taskbar button.minimized {
            color: #${palette.muted};
          }

          #wireplumber,
          #backlight,
          #network,
          #battery,
          #clock {
            padding: 4px 12px;
            color: #${palette.fg};
          }

          #wireplumber.muted {
            color: #${palette.muted};
          }

          #network.disconnected,
          #battery.critical:not(.charging) {
            color: #${palette.red};
          }

          #battery.charging,
          #battery.plugged {
            color: #${palette.green};
          }
        '';
      };
    };
}
