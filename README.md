<h1 align="center">maoOS</h1>

<p align="center">My NixOS configuration: niri, Quickshell and gruvbox</p>

<p align="center">
  <img src="walls/5.png" alt="The wallpaper: a line drawing of a turntable">
</p>

maoOS is made for my PC and nobody else's. Installing it as is **erases your disk** and sets up my user, my monitors and a Swedish keyboard. Use it for inspiration :)

## Run

My Neovim, without installing anything:

```sh
nix run github:simplymao/nix#neovim
```

The other programs in [apps](apps) run the same way.

## Use

Rebuild, from anywhere:

```sh
nh os switch
```

Update, then rebuild:

```sh
tack update
```

Clean up old generations:

```sh
nh clean all
```

## Install

This **erases the whole disk** set as `device` in [disk.nix](things/disk.nix). From the NixOS installer, inside this repo:

```sh
sudo nix --extra-experimental-features "nix-command flakes" run github:nix-community/disko -- --mode destroy,format,mount --flake .#mao
sudo nixos-install --flake .#mao --no-root-passwd
```

The password is `hashedPassword` in [mao.nix](things/mao.nix). Make a new one with `mkpasswd -m yescrypt`.

### Secure Boot

EAC games need it. Clear the keys in the firmware first, then:

```sh
sudo sbctl create-keys
sudo sbctl enroll-keys --microsoft --custom
sudo sbctl list-enrolled-keys
```

Only turn Secure Boot on if the last one lists `CachyOS EAC CA` under db. Keep `--microsoft`, the GPU needs it. Leave out `--firmware-builtin` on ASUS and Gigabyte boards. Never `sbctl sign` the kernel or bootloader, they have to stay signed by CachyOS.

## Look around

- **[fleet](fleet)** has the machines: [mao](fleet/mao.nix) is the PC.
- **[things](things)** has what a machine can have, one file each. They import each other as `my.<name>`.
- **[apps](apps)** has the programs with their config built in.
- **[theme](theme)** has the colours and fonts.
- **[walls](walls)** has the wallpapers.
- **[.tack](.tack)** has the inputs, pinned with tack instead of flake inputs.

The layout comes from [sanguinix](https://git.vimjoyer.com/vimjoyer/sanguinix).
