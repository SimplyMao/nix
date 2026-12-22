{ inputs, ... }:
{
  # Only niri-flake's package is used, not its NixOS module, which would also
  # pull in gnome-keyring, a polkit agent and so on.
  wrappers.niri =
    { wlib, pkgs, ... }:
    {
      imports = [ wlib.wrapperModules.niri ];

      # Built against niri-flake's own nixpkgs, so it comes from their cachix
      # (see nixos.nix) instead of compiling locally.
      package = inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.niri-unstable;
      "config.kdl".content = builtins.readFile ./config.kdl;
    };
}
