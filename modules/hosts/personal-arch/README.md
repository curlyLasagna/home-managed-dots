# personal-arch

Native Arch Linux (x86_64) host sharing the `personal-macbook` CLI stack and fonts,
paired with Alacritty, MangoWM, Waybar, and Zathura.

Notes:

- `targets.genericLinux.enable = true` integrates Nix-installed desktop entries, fonts, and session variables on Arch Linux.
- `alacritty`, `waybar`, and `mangowm` binaries are managed via `pacman`; Home Manager manages their configs.
- `zathura` is installed and configured via Home Manager and wired into `xdg.mimeApps`.

Run:

```sh
home-manager build --flake .#personal-arch
home-manager switch --flake .#personal-arch
```
