{
  self,
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.desktop = moduleWithSystem (
    {...}: {pkgs, ...}: let
      modules = with self.nixosModules; [
        core
        niri
        keyd
        bash
        git
        nvim
        claude-code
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
    }
  );
}
