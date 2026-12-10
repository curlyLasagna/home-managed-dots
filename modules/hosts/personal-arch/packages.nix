{ ... }:
{
  flake.homeModules."personal-arch-packages" =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      bemenuOpts = config.home.sessionVariables.BEMENU_OPTS or "";
      bemenuAskpass = pkgs.writeShellApplication {
        name = "bemenu-askpass";
        text = ''
          ${
            lib.optionalString (bemenuOpts != "") ''
              if [ -z "''${BEMENU_OPTS:-}" ]; then
                export BEMENU_OPTS=${lib.escapeShellArg bemenuOpts}
              fi
            ''
          }exec bemenu \
            --prompt "''${1:-Password: }" \
            --password indicator \
            < /dev/null
        '';
      };
    in
    {
      home.packages = [
        bemenuAskpass
      ];

      home.sessionVariables = {
        SSH_ASKPASS = lib.getExe bemenuAskpass;
        SSH_ASKPASS_REQUIRE = "prefer";
      };
    };
}
