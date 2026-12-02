{ ... }:
{
  flake.homeModules."zathura" =
    { ... }:
    {
      programs.zathura = {
        enable = true;
        options = {
          font = "ZedMono Nerd Font 12";
          selection-clipboard = "clipboard";
          adjust-open = "best-fit";
          recolor = false;
          statusbar-home-tilde = true;
          window-title-basename = true;
        };
      };
    };
}
