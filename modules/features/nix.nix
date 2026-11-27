{
  modules.nixos.base = {
    documentation.nixos.enable = false;

    nix = {
      channel.enable = false;
      optimise.automatic = true;
      settings.experimental-features = ["nix-command" "flakes"];
    };

    nixpkgs.config.allowUnfree = true;

    # Running binaries that weren't built for NixOS
    programs.nix-ld.enable = true;
    programs.appimage = {
      enable = true;
      binfmt = true;
    };
  };
}
