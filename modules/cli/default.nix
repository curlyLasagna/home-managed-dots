{ config, ... }:
let
  hm = config.flake.homeModules;
in
{
  flake.homeModules."cli" = {
    imports = [
      hm.spell
      hm.lua
      hm.markdown
      hm.nix
      hm.core
      hm.yaml
      hm.fish
      hm.starship
      hm.zsh
      hm.direnv
      hm.yazi
      hm.herdr
      hm.docker
      hm.eza
      hm.fzf
      hm.git
      hm.lazygit
      hm.zoxide
      hm.hunk
      hm.javascript
    ];
  };
}
