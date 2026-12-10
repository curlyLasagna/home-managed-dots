{ ... }:
{
  flake.homeModules."fuzzel" =
    { config, ... }:
    let
      palette = config.myHost.colorscheme.palette;
    in
    {
      programs.fuzzel = {
        enable = true;
        settings = {
          main = {
            font = "ZedMono Nerd Font:size=12";
            terminal = "alacritty -e";
            layer = "overlay";
            prompt = "\"> \"";
            lines = 12;
            width = 45;
          };

          colors = {
            background = "${palette.bg}f2";
            text = "${palette.fg}ff";
            prompt = "${palette.accent}ff";
            placeholder = "${palette.muted}ff";
            input = "${palette.fg}ff";
            match = "${palette.yellow}ff";
            selection = "${palette.selection}ff";
            selection-text = "${palette.fg}ff";
            selection-match = "${palette.accent}ff";
            border = "${palette.accent}ff";
          };

          border = {
            width = 2;
            radius = 0;
          };
        };
      };
    };
}
