{ ... }:
{
  flake.homeModules.yazi = {
    programs.yazi = {
      enable = true;
      shellWrapperName = "y";
      enableFishIntegration = true;
      enableZshIntegration = true;

      settings = {
        mgr = {
          ratio = [
            1
            3
            4
          ];
          sort_by = "natural";
          sort_sensitive = false;
          sort_reverse = false;
          sort_dir_first = true;
          linemode = "none";
          show_hidden = false;
          show_symlink = true;
        };

        preview = {
          wrap = "yes";
          tab_size = 2;
          max_width = 1000;
          max_height = 1000;
          cache_dir = "";
          image_filter = "triangle";
          image_quality = 75;
          sixel_fraction = 15;
          ueberzug_scale = 1;
          ueberzug_offset = [
            0
            0
            0
            0
          ];
        };

        opener = {
          edit = [
            {
              run = ''''${EDITOR:-vi} "$@"'';
              block = true;
              for = "unix";
              desc = "Edit with $EDITOR";
            }
          ];
        };

        open = {
          rules = [
            {
              url = "*/";
              use = [
                "edit"
                "open"
                "reveal"
              ];
            }
            {
              mime = "text/*";
              use = [
                "edit"
                "reveal"
              ];
            }
            {
              mime = "image/*";
              use = [
                "open"
                "reveal"
              ];
            }
            {
              mime = "{audio,video}/*";
              use = [
                "play"
                "reveal"
              ];
            }
            {
              mime = "application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}";
              use = [
                "extract"
                "reveal"
              ];
            }
            {
              mime = "application/{json,x-ndjson}";
              use = [
                "edit"
                "reveal"
              ];
            }
            {
              mime = "*/javascript";
              use = [
                "edit"
                "reveal"
              ];
            }
            {
              mime = "inode/x-empty";
              use = [
                "edit"
                "reveal"
              ];
            }
            {
              url = "*";
              use = [
                "edit"
                "open"
                "reveal"
              ];
            }
          ];
        };
      };

      keymap = {
        mgr = {
          prepend_keymap = [
            {
              on = [ "e" ];
              run = ''shell "$EDITOR \"$@\"" --block'';
              desc = "Edit file with $EDITOR";
            }
          ];
        };
      };
    };
  };
}
