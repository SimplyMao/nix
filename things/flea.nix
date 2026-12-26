{ pkgs, inputs, ... }:
{
  nixpkgs.overlays = [ inputs.flea.overlays.default ];

  environment.systemPackages = [
    pkgs.flea
    pkgs._7zz-rar
    pkgs.localsend-cli
  ];
  xdg.mime.defaultApplications."inode/directory" = "com.thisisgm.flea.desktop";
}
