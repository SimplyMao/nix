{ inputs, ... }: {
  nixpkgsOverlays = [ inputs.flea.overlays.default ];

  modules.nixos.desktop = { pkgs, ... }: {
    environment.systemPackages = [
      pkgs.flea
      pkgs._7zz-rar
      pkgs.localsend-cli
    ];

    xdg.mime.defaultApplications."inode/directory" = "com.thisisgm.flea.desktop";
  };
}
