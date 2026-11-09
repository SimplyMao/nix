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
      audio
      bootloader
      network
      nix-settings
      hardware
      locale
    ];
  in {
    imports = modules;

    programs.nano.enable = false;
    system.stateVersion = "26.05";
  };
}
