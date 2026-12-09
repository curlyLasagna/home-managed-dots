{ ... }:
{
  flake.homeModules."kanshi" =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.services.kanshi;
    in
    {
      services.kanshi = {
        enable = true;

        settings = [
          {
            profile = {
              name = "undocked";
              outputs = [
                {
                  criteria = "LG Display 0x069C Unknown";
                  status = "enable";
                  mode = "preferred";
                  position = "0,0";
                  scale = 1.0;
                  transform = "normal";
                }
              ];
            };
          }
          {
            profile = {
              name = "docked";
              outputs = [
                {
                  criteria = "LG Display 0x069C Unknown";
                  status = "disable";
                }
                {
                  criteria = "ASUSTek COMPUTER INC MS27UC 0x01010101";
                  status = "enable";
                  mode = "3840x2160@60.000Hz";
                  position = "0,0";
                  scale = 2.0;
                  transform = "normal";
                }
              ];
            };
          }
        ];
      };

      # Upstream services.kanshi references ${cfg.package}/bin/{kanshi,kanshictl}.
      # When package is pkgs.emptyDirectory (pacman-managed), point systemd at /usr/bin.
      systemd.user.services.kanshi.Service = lib.mkIf (cfg.package == pkgs.emptyDirectory) {
        ExecStart = lib.mkForce "/usr/bin/kanshi";
        ExecReload = lib.mkForce "/usr/bin/kanshictl reload";
      };
    };
}
