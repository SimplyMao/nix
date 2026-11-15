{
  self,
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.desktop = moduleWithSystem ({...}: {pkgs, ...}: let
    modules = with self.nixosModules; [
      core
      audio
      network
      niri
      keyd
      nix-ld
      systemTheme
    ];
  in {
    imports = modules;

    nixpkgs.overlays = [inputs.helium.overlays.default];

    environment.systemPackages = with pkgs; [
      discord
      cider-2
      helium
      aria2
      nitch
      yazi
      mpv
    ];
  });
}
