{ inputs, ... }: {
  nixpkgsOverlays = [ inputs.flea.overlays.default ];

  modules.nixos.desktop = { pkgs, ... }: {
    environment.systemPackages = [
      pkgs.flea
      pkgs._7zz-rar
      pkgs.localsend-cli
    ];

    xdg.mime.defaultApplications."inode/directory" = "com.thisisgm.flea.desktop";

    # LocalSend: UDP multicast for discovery, TCP for the HTTP transfer
    networking.firewall = {
      allowedTCPPorts = [ 53317 ];
      allowedUDPPorts = [ 53317 ];
    };
  };
}
