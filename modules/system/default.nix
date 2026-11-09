{ self, ... }: {
  flake.nixosModules.system =
    { ... }:
    let
      modules = with self.nixosModules; [
        bootloader
        hardware
        network
        locale
        audio
        user
        nix
      ];
    in
    {
      imports = modules;
    };
}
