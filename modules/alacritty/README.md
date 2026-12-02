# alacritty

Home Manager aspect that enables Alacritty and applies a theme via Home Manager's
built-in `programs.alacritty.theme` (backed by `pkgs.alacritty-theme`). Launches
`myHost.defaultShell` and, when `myHost.multiplexer` is not `"none"`, starts the
configured multiplexer.
