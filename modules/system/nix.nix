{ ... }: {
  flake.nixosModules.nix = { ... }: {
    system.stateVersion = "26.05";
    documentation.nixos.enable = false;

    security.sudo.extraConfig = ''
      Defaults pwfeedback
    '';

    programs = {
      appimage = {
        enable = true;
        binfmt = true;
      };
      nix-ld.enable = true;
    };

    nix = {
      channel.enable = false;
      optimise.automatic = true;
      settings.experimental-features = [ "nix-command" "flakes" ];
    };

    nixpkgs.config.allowUnfree = true;
  };
}