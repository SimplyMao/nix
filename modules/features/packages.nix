{ inputs, ... }: {
  flake.nixosModules.packages = { pkgs, ... }: {
    nixpkgs.overlays = [ inputs.helium.overlays.default ];

    programs.gamemode.enable = true;
    programs.steam.enable = true;
    programs.nano.enable = false;
    programs.nh = {
      enable = true;
      flake = "$HOME/nix";
      clean = {
        enable = true;
        extraArgs = "--keep-since 7d --keep 5";
      };
    };

    environment.systemPackages = with pkgs; [
      faugus-launcher
      claude-code
      discord
      cider-2
      helium
      aria2
      nitch
      yazi
      mpv
    ];
  };
}
