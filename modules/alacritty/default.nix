{ ... }:
{
  flake.homeModules."alacritty" =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      useMultiplexer = config.myHost.multiplexer != "none";
      isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
    in
    {
      programs.alacritty = {
        enable = true;
        settings = {
          general.import = [
            "${pkgs.alacritty-theme}/share/alacritty-theme/hatsunemiku.toml"
          ];
          terminal.shell = {
            program = "${pkgs.${config.myHost.defaultShell}}/bin/${config.myHost.defaultShell}";
            args =
              if useMultiplexer then
                [
                  "--login"
                  "--interactive"
                  "-c"
                  config.myHost.multiplexer
                ]
              else
                [
                  "--login"
                  "--interactive"
                ];
          };
          window = {
            padding = {
              x = 10;
              y = 8;
            };
            startup_mode = "Windowed";
            dynamic_padding = true;
            dynamic_title = true;
            decorations = if isDarwin then "Buttonless" else "None";
            decorations_theme_variant = "Dark";
          }
          // lib.optionalAttrs isDarwin {
            option_as_alt = "Both";
          };
          font = {
            normal = {
              family = "ZedMono Nerd Font";
              style = "Light";
            };
            size = 14;
          };
          selection.save_to_clipboard = true;
        };
      };
    };
}
