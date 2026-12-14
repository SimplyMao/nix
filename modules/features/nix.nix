{
  modules.nixos.base = {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    programs.nix-ld.enable = true;
    nixpkgs.config.allowUnfree = true;

    nix.optimise.automatic = true;
    documentation.nixos.enable = false;
  };
}
