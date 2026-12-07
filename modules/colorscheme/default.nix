{ lib, ... }:
let
  palettes = {
    "kanagawa-wave" = {
      bg = "1f1f28"; # sumiInk3
      bgAlt = "16161d"; # sumiInk0
      surface = "2a2a37"; # sumiInk4
      border = "54546d"; # sumiInk6
      fg = "dcd7ba"; # fujiWhite
      muted = "727169"; # fujiGray
      selection = "223249"; # waveBlue1
      overlay = "2d4f67"; # waveBlue2
      accent = "7e9cd8"; # crystalBlue
      green = "98bb6c"; # springGreen
      yellow = "e6c384"; # carpYellow
      red = "e82424"; # samuraiRed
      cyan = "7aa89f"; # waveAqua2
      magenta = "957fb8"; # oniViolet
      orange = "ffa066"; # surimiOrange
      shadow = "000000";
    };

    "kanagawa-dragon" = {
      bg = "181616"; # dragonBlack3
      bgAlt = "0d0c0c"; # dragonBlack0
      surface = "282727"; # dragonBlack4
      border = "625e5a"; # dragonBlack6
      fg = "c5c9c5"; # dragonWhite
      muted = "737c73"; # dragonAsh
      selection = "223249"; # waveBlue1
      overlay = "2d4f67"; # waveBlue2
      accent = "8ba4b0"; # dragonBlue2
      green = "87a987"; # dragonGreen
      yellow = "c4b28a"; # dragonYellow
      red = "c4746e"; # dragonRed
      cyan = "8ea4a2"; # dragonAqua
      magenta = "8992a7"; # dragonViolet
      orange = "b6927b"; # dragonOrange
      shadow = "000000";
    };

    "kanagawa-lotus" = {
      bg = "f2ecbc"; # lotusWhite3
      bgAlt = "d5cea3"; # lotusWhite0
      surface = "e7dba0"; # lotusWhite4
      border = "8a8980"; # lotusGray3
      fg = "545464"; # lotusInk1
      muted = "716e61"; # lotusGray2
      selection = "c7d7e0"; # lotusBlue1
      overlay = "b5cbd2"; # lotusBlue2
      accent = "4d699b"; # lotusBlue4
      green = "6f894e"; # lotusGreen
      yellow = "77713f"; # lotusYellow
      red = "c84053"; # lotusRed
      cyan = "597b75"; # lotusAqua
      magenta = "624c83"; # lotusViolet4
      orange = "cc6d00"; # lotusOrange
      shadow = "000000";
    };
  };
in
{
  flake.homeModules."colorscheme" =
    { config, ... }:
    let
      cfg = config.myHost.colorscheme;
    in
    {
      options.myHost.colorscheme = {
        name = lib.mkOption {
          type = lib.types.enum (builtins.attrNames palettes);
          default = "kanagawa-wave";
          description = "Active colorscheme name shared across modules.";
        };

        palette = lib.mkOption {
          type = lib.types.attrsOf lib.types.str;
          default = palettes.${cfg.name};
          description = "Canonical 6-digit hex color palette (without leading '#' or '0x').";
        };
      };
    };
}
