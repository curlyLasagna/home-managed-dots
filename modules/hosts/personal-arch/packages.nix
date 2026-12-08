{ ... }:
{
  flake.homeModules."personal-arch-packages" =
    { lib, pkgs, ... }:
    let
      fuzzelAskpass = pkgs.writeShellApplication {
        name = "fuzzel-askpass";
        text = ''
          exec fuzzel \
            --dmenu \
            --prompt-only "''${1:-Password: }" \
            --password \
            --cache /dev/null
        '';
      };
    in
    {
      home.packages = [
        fuzzelAskpass
      ];

      home.sessionVariables = {
        SSH_ASKPASS = lib.getExe fuzzelAskpass;
        SSH_ASKPASS_REQUIRE = "prefer";
      };
    };
}
