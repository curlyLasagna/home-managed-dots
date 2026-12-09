{ inputs, ... }:
let
  hm = inputs.self.homeModules;

  pkgsLinux = import inputs.nixpkgs {
    system = "x86_64-linux";
    config.allowUnfree = true;
  };
in
{
  flake.homeConfigurations."personal-arch" = inputs.home-manager.lib.homeManagerConfiguration {
    pkgs = pkgsLinux;
    extraSpecialArgs = { inherit inputs; };
    modules = [
      hm."global-options"
      (
        { ... }:
        {
          myHost = {
            defaultShell = "fish";
            multiplexer = "herdr";
            git = {
              name = "Luis";
              email = "luis.gcodes@gmail.com";
              githubUserName = "curlyLasagna";
            };
          };
        }
      )
      (
        {
          config,
          pkgs,
          ...
        }:
        {
          targets.genericLinux.enable = true;

          home = {
            username = "luis";
            homeDirectory = "/home/${config.home.username}";
            stateVersion = "23.11";
            sessionPath = [
              "${config.home.homeDirectory}/.local/bin"
            ];
          };

          programs.home-manager.enable = true;
          services.home-manager.autoExpire = {
            enable = true;
            frequency = "weekly";
            timestamp = "-7 days";
          };

          # Manage configs only; binaries are installed via pacman on Arch Linux.
          # (waybar, mango & kanshi upstream HM options are non-nullable, so emptyDirectory avoids installing them.)
          programs.alacritty.package = null;
          programs.fuzzel.package = null;
          programs.zathura.package = null;
          programs.waybar.package = pkgs.emptyDirectory;
          wayland.windowManager.mango.package = pkgs.emptyDirectory;
          services.kanshi.package = pkgs.emptyDirectory;

          xdg = {
            enable = true;
            configFile."mimeapps.list".force = true;
            mimeApps = {
              enable = true;
              defaultApplications = {
                "application/pdf" = [ "org.pwmt.zathura.desktop" ];
                "text/html" = [ "firefox.desktop" ];
                "application/xhtml+xml" = [ "firefox.desktop" ];
                "x-scheme-handler/http" = [ "firefox.desktop" ];
                "x-scheme-handler/https" = [ "firefox.desktop" ];
                "x-scheme-handler/about" = [ "firefox.desktop" ];
                "x-scheme-handler/unknown" = [ "firefox.desktop" ];
              };
            };
          };
        }
      )
      # Shared CLI & fonts
      hm.cli
      hm.fonts
      # Host specific
      hm."personal-arch-packages"
      # Terminal & desktop
      hm.alacritty
      hm.fuzzel
      hm.kanshi
      hm.mangowm
      hm.waybar
      hm.zathura
    ];
  };
}
