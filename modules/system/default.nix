{ self, ... }: {
  flake.nixosModules.system =
    { ... }:
    let
      modules = with self.nixosModules; [
        bootloader
        networking
        hardware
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
