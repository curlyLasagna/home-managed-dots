{ ... }:
{
  flake.homeModules."zed-editor" =
    { pkgs, ... }:
    let
      texpressoTonic = pkgs.writeShellScriptBin "texpresso-tonic" ''
        args=()
        for arg in "$@"; do
          if [ "$arg" != "-k" ]; then
            args+=("$arg")
          fi
        done
        exec "${pkgs.texpresso}/bin/texpresso-xetex" "''${args[@]}"
      '';
      texpresso = pkgs.symlinkJoin {
        name = "texpresso-wrapped";
        paths = [
          pkgs.texpresso
          texpressoTonic
        ];
      };
    in
    {
      programs.zed-editor.userSettings.lsp = {
        texpresso-lsp = {
          initialization_options = {
            texpresso_path = "${texpresso}/bin/texpresso";
          };
          settings = {
            preview_follow_cursor = true;
          };
        };
        texlab = {
          settings = {
            texlab = {
              build = {
                onSave = false;
              };
            };
          };
        };
        biome = {
          settings = {
            require_config_file = true;
            inline_config = {
              linter = {
                rules = {
                  complexity = {
                    noStaticOnlyClass = "off";
                  };
                };
              };
            };
          };
        };
        nixd = {
          settings = {
            diagnostic = {
              suppress = [ "sema-extra-with" ];
            };
          };
        };
        vtsls = {
          settings = {
            typescript.updateImportsOnFileMove.enabled = "always";
            javascript.updateImportsOnFileMove.enabled = "always";
          };
          enable_lsp_tasks = true;
        };

        tinymist.settings = {
          exportPdf = "onSave";
          outputPath = "$root/$name";
        };
      };
    };
}
