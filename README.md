# ❄️ Home-manager managed dotfiles ❄️

Home-manager config for macOS (Apple Silicon) and Linux.
> Home is where your dots is :)



## Setup

### Install nix via Determinate Nix Installer

`curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install`

### Clone repo

`git clone https://github.com/curlyLasagna/home-managed-dots`

### Enable flakes

Add the following line in your `nix.conf` file

`experimental-features = nix-command flakes`

## Hosts

This flake exposes these Home Manager configurations:

- `personal-macbook`: MacBook for personal and work use
- `secured-linux`: powerful Linux desktop
- `personal-arch`: native Arch Linux host with MangoWM, Waybar, Alacritty, and Zathura

## Apply Configuration

If `home-manager` is already installed:

```sh
home-manager switch --flake .#personal-macbook
```

If you do not have `home-manager` installed yet (bootstrap via `nix run`):

```sh
nix run home-manager/master -- switch --flake .#personal-macbook
```

Replace `personal-macbook` with the host you want.

### Arch Linux (`personal-arch`)

Use `.#personal-arch` for the native Arch Linux desktop configuration.

```sh
nix run home-manager/master -- switch --flake .#personal-arch
```

### macOS

![](static/macos_screen.png)

```sh
nix run home-manager/master -- switch --flake .#personal-macbook
```

#### Add ssh key to keychain

Interact with remote repos without having to enter your passphrase:

`ssh-add --apple-use-keychain <private key path>`

## Philosphy

I've enjoyed my time setting up a declarative config that I can (sort of) understand.

I feel in control of my machine and that gives me a peace of mind.

I also wasn't a fan of having to learn different syntax per config (lua is cool and all but it's not my cup of tea 🫣)

## Structure

![](static/architecture.svg)

Applied [flake-parts](https://flake.parts/index.html) framework via AI agents because I learn by doing... and **doing** was a lot of fixing errors and understanding the abstractions.

## Update packages

`nix flake update` to update the flake inputs
