{...}: {
  # Settings only this machine needs
  flake.nixosModules.maoConfiguration = {...}: {
    imports = [
      ./_hardware-configuration.nix
    ];

    networking.hostName = "nixos";
  };
}
