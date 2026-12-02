{ ... }:
{
  flake.homeModules."fuzzel" =
    { ... }:
    {
      programs.fuzzel = {
        enable = true;
        settings = {
          main = {
            font = "ZedMono Nerd Font:size=13";
            terminal = "alacritty -e";
            layer = "overlay";
            prompt = "\"> \"";
            lines = 12;
            width = 45;
          };

          # Kanagawa Wave
          colors = {
            background = "1f1f28f2";
            text = "dcd7baff";
            prompt = "7e9cd8ff";
            placeholder = "727169ff";
            input = "dcd7baff";
            match = "e6c384ff";
            selection = "223249ff";
            selection-text = "dcd7baff";
            selection-match = "7e9cd8ff";
            border = "7e9cd8ff";
          };

          border = {
            width = 2;
            radius = 0;
          };
        };
      };
    };
}
