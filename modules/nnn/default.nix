{ ... }:
{
  flake.homeModules.nnn =
    { pkgs, ... }:
    {
      programs.nnn = {
        enable = true;
        package = pkgs.nnn.override { withNerdIcons = true; };
        enableFishIntegration = true;
        enableZshIntegration = true;
        quitcd = true;
        options = {
          e = true;
        };
      };
    };
}
