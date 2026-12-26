{
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.optimise.automatic = true;

  programs.nix-ld.enable = true;
  documentation.nixos.enable = false;
}
