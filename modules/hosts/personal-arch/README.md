# personal-arch

Native Arch Linux (x86_64) host.

Notes:

- `targets.genericLinux.enable = true` integrates Nix-installed desktop entries, fonts, and session variables on Arch Linux.

Run:

```sh
home-manager build --flake .#personal-arch
home-manager switch --flake .#personal-arch
```
