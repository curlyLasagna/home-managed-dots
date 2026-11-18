{ ... }:
{
  flake.homeModules."worktrunk" =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      shell = config.myHost.defaultShell;
    in
    {
      programs.worktrunk = {
        enable = true;
        enableFishIntegration = shell == "fish";
        enableZshIntegration = shell == "zsh";
        enableBashIntegration = shell == "bash";
        enableNushellIntegration = shell == "nu" || shell == "nushell";
      };
    };
}
