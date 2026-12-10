{ ... }:
{
  flake.homeModules."bemenu" =
    { config, ... }:
    let
      palette = config.myHost.colorscheme.palette;
    in
    {
      programs.bemenu = {
        enable = true;
        settings = {
          bottom = true;
          ignorecase = true;
          fn = "ZedMono Nerd Font 12";
          prompt = ">";
          border = 2;
          border-radius = 0;

          tb = "#${palette.bg}f2";
          tf = "#${palette.accent}";
          fb = "#${palette.bg}f2";
          ff = "#${palette.fg}";
          cb = "#${palette.accent}";
          cf = "#${palette.bg}";
          nb = "#${palette.bg}f2";
          nf = "#${palette.fg}";
          hb = "#${palette.selection}";
          hf = "#${palette.accent}";
          fbb = "#${palette.bg}f2";
          fbf = "#${palette.muted}";
          sb = "#${palette.selection}";
          sf = "#${palette.yellow}";
          ab = "#${palette.bg}f2";
          af = "#${palette.fg}";
          scb = "#${palette.bg}f2";
          scf = "#${palette.muted}";
          bdr = "#${palette.accent}";
        };
      };
    };
}
