# maoOS — NixOS

maoOS has officially moved to NixOS :D

## Structure

The flake uses [flake-parts](https://github.com/hercules-ci/flake-parts) and
[import-tree](https://github.com/vic/import-tree). Every `.nix` file under `modules/` is
loaded automatically, except files starting with `_`.

```
modules/
├── parts.nix                     # flake-parts systems
├── hosts/
│   └── mao/
│       ├── default.nix           # nixosConfigurations.nixos: list of modules
│       ├── system.nix            # `maoConfiguration`: hostname + hardware config
│       └── _hardware-configuration.nix
├── attrs/
│   └── desktop/                  # `desktop`: core, niri, keyd, bash, git, nvim, claude-code + apps
├── system/
│   ├── core/                     # `core`: base system every host gets
│   │   ├── default.nix           # imports the modules below, stateVersion
│   │   ├── audio.nix             # pipewire
│   │   ├── bootloader.nix        # systemd-boot, plymouth, kernel
│   │   ├── hardware.nix          # firmware, AMD graphics, zram, fstrim/fwupd
│   │   ├── locale.nix            # timezone, locale, console keymap
│   │   ├── network.nix           # NetworkManager, DNS, firewall
│   │   ├── nix-settings.nix      # nix settings, nh, nix-ld; perSystem args (themeDir)
│   │   └── user.nix              # user account
│   └── theme/                    # `theme`: colors, fonts, gtk
│       ├── colors.nix            # `theme` script + runtime matugen templates
│       ├── fonts.nix             # fonts and fontconfig settings
│       └── gtk.nix               # adw-gtk3 + generated gtk.css
└── features/                     # one app per folder; wrappers are also flake packages
    ├── bash/                     # shell env & prompt
    ├── claude-code/              # claude-code CLI
    ├── foot/                     # foot terminal (packages.foot)
    ├── gaming/                   # steam, gamemode, faugus-launcher
    ├── git/                      # git identity
    ├── keyd/                     # caps lock = esc on tap, super on hold
    ├── mako/                     # notifications (packages.mako)
    ├── niri/                     # niri session (packages.niri); imports theme, bar, foot, mako
    ├── nvim/                     # neovim (packages.nvim) + config, symlinked to ~/.config/nvim
    └── quickshell/               # bar (packages.quickshell) + QML
walls/
└── ...                           # wallpapers
```

## First-time setup

### Set your username

The username `mao` appears in three places:

- `modules/system/core/user.nix`: `users.users.mao`
- `modules/system/core/nix-settings.nix`: `themeDir`
- `modules/features/git/default.nix`: your git name and email

### Set your hostname

In `modules/hosts/mao/system.nix`, set `networking.hostName`, and rename
`nixosConfigurations.nixos` in `modules/hosts/mao/default.nix` to match. `nh` picks the
configuration by hostname.

### Copy your hardware-configuration.nix

Replace `modules/hosts/mao/_hardware-configuration.nix` with your own. Keep the leading `_`
so import-tree doesn't load it as a flake module.

### Drivers for your hardware

In `modules/system/core/hardware.nix`, adjust the hardware-specific settings
(e.g., AMD/Intel/Nvidia graphics).

### Monitors

The `output` blocks in `modules/features/niri/default.nix` are set up for my two monitors. Change
them to match yours (`niri msg outputs` lists them).

### Locale & keyboard

`modules/system/core/locale.nix` uses Europe/Stockholm with Swedish formats and keymap.
The niri keyboard layout (`xkb`) in `modules/features/niri/default.nix` is `se`.

### Wallpaper & colors

Press `Mod+W` (or run `theme`) to pick a wallpaper from `~/nix/walls` (override with `$WALLPAPER_DIR`),
or run `theme /path/to/image`. [matugen](https://github.com/InioX/matugen) generates a Material You
scheme from it at runtime, and niri, foot, mako, quickshell, GTK and neovim pick it up
without a rebuild. Apps add their colors as `matugen.templates` (see `modules/system/theme/colors.nix`).

### Rebuild your system

For the first rebuild, cd into your nix configuration directory and run:

```bash
sudo nixos-rebuild switch --flake .#nixos
```

After that, you will have `nh` installed, which makes rebuilding easier. Run `nh os switch` from anywhere, or to update flakes and rebuild:

```bash
nh os switch --update
```

Old generations are cleaned up automatically by `nh clean` (keeps the last 5 and anything from the past week).
Run `nix flake check` before pushing; it evaluates the system.
