{moduleWithSystem, ...}: {
  flake.nixosModules.nix-ld = moduleWithSystem ({...}: {...}: {
    programs.nix-ld.enable = true;
  });
}
