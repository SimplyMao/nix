{ pkgs, inputs, ... }:
# Only niri-flake's package is used, not its NixOS module, which would also pull in
# gnome-keyring, a polkit agent and so on. It's built against niri-flake's own nixpkgs,
# so it comes from their cachix (see things/niri.nix) instead of compiling locally.
inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.niri-unstable
