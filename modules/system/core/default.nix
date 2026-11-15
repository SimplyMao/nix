{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.core = {
    pkgs,
    lib,
    ...
  }: let
    modules = with self.nixosModules; [
      user
      bootloader
      nix-settings
      hardware
      locale
      fonts
    ];
  in {
    imports = modules;

    programs.nano.enable = false;
    system.stateVersion = "26.05";
  };
}
