{ inputs, ... }: {
  # Built from a source-only tack pin against our own nixpkgs, so the upstream
  # flake's nixpkgs and fenix inputs are never fetched. Used by the Neovim Nix
  # wrapper and the nix-lint check.
  packages = pkgs: {
    nib = pkgs.callPackage "${inputs.nib}/nix/package.nix" { };
  };
}
