# maoOS — NixOS

maoOS has officially moved to NixOS :D

## Structure

The flake uses [flake-parts](https://github.com/hercules-ci/flake-parts) and
[import-tree](https://github.com/vic/import-tree). Every `.nix` file under `modules/` is
loaded automatically, except files starting with `_`.

```
modules/
├── parts.nix                     # flake-parts systems
├── features/
│   ├── default.nix               # imports every feature module
│   ├── bash.nix                  # shell env & prompt
│   ├── colors.nix                # `theme` script + runtime matugen templates
│   ├── foot.nix                  # foot terminal wrapped via nix-wrapper-modules
│   ├── fuzzel.nix                # fuzzel launcher wrapped via nix-wrapper-modules
│   ├── git.nix                   # git identity
│   ├── gtk.nix                   # adw-gtk3 + generated gtk.css
│   ├── keyd.nix                  # caps lock = esc on tap, super on hold
│   ├── mako.nix                  # notifications wrapped via nix-wrapper-modules
│   ├── neovim.nix                # neovim via nix-wrapper-modules (LSPs, treesitter toolchain)
│   ├── nvim/                     # neovim config (vim.pack), symlinked to ~/.config/nvim
│   ├── niri.nix                  # niri compositor, monitors, keybinds, wallpaper, ly & auth (oo7/soteria)
│   ├── packages.nix              # system packages, gaming (steam, gamemode), nh
│   ├── quickshell.nix            # quickshell bar wrapped via nix-wrapper-modules
│   ├── quickshell/               # bar QML (workspaces, tray, theme)
│   └── theme.nix                 # fonts and fontconfig settings
├── system/
│   ├── default.nix               # imports every system module
│   ├── audio.nix                 # pipewire
│   ├── bootloader.nix            # systemd-boot, plymouth, latest kernel
│   ├── hardware.nix              # firmware, AMD graphics, zram, fstrim/fwupd
│   ├── locale.nix                # timezone, locale, console keymap
│   ├── networking.nix            # hostname, NetworkManager, DNS, firewall
│   ├── nix.nix                   # nix settings, stateVersion, nix-ld, appimage
│   └── user.nix                  # user account
└── hosts/
    └── mao/
        ├── default.nix           # nixosConfigurations.nixos (features + system + hardware)
        └── _hardware-configuration.nix
walls/
└── ...                           # wallpapers
```

## First-time setup

### Set your username

The username `mao` appears in three places:

- `modules/system/user.nix`: `users.users.mao`
- `modules/features/colors.nix`: `themeDir`
- `modules/features/git.nix`: your git name and email

### Set your hostname

In `modules/system/networking.nix`, set `networking.hostName`, and rename
`nixosConfigurations.nixos` in `modules/hosts/mao/default.nix` to match. `nh` picks the
configuration by hostname.

### Copy your hardware-configuration.nix

Replace `modules/hosts/mao/_hardware-configuration.nix` with your own. Keep the leading `_`
so import-tree doesn't load it as a flake module.

### Drivers for your hardware

In `modules/system/hardware.nix`, adjust the hardware-specific settings
(e.g., AMD/Intel/Nvidia graphics).

### Monitors

The `output` blocks in `modules/features/niri.nix` are set up for my two monitors. Change
them to match yours (`niri msg outputs` lists them).

### Locale & keyboard

`modules/system/locale.nix` uses Europe/Stockholm with Swedish formats and keymap.
The niri keyboard layout (`xkb`) in `modules/features/niri.nix` is `se`.

### Wallpaper & colors

Press `Mod+W` (or run `theme`) to pick a wallpaper from `~/nix/walls` (override with `$WALLPAPER_DIR`),
or run `theme /path/to/image`. [matugen](https://github.com/InioX/matugen) generates a Material You
scheme from it at runtime, and niri, foot, fuzzel, mako, quickshell, GTK and neovim pick it up
without a rebuild. Apps add their colors as `matugen.templates` (see `modules/features/colors.nix`).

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
