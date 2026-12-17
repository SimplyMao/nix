{ inputs, ... }: {
  nixpkgsOverlays = [ inputs.flea.overlays.default ];

  modules.nixos.desktop = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.flea ];

    xdg.mime.defaultApplications."inode/directory" = "com.thisisgm.flea.desktop";
  };
}
