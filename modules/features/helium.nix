{ inputs, ... }: {
  nixpkgsOverlays = [ inputs.helium.overlays.default ];

  modules.nixos.desktop = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.helium ];
  };
}
