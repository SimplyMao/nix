{ inputs, ... }: {
  packages = pkgs: {
    nib = pkgs.callPackage "${inputs.nib}/nix/package.nix" { };
  };
}
