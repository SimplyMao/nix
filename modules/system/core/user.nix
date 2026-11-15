{
  self,
  ...
}: {
  flake.nixosModules.user = {
    pkgs,
    lib,
    ...
  }: let
    modules = with self.nixosModules; [
      bash
    ];
  in {
    imports = modules;
    users.users.mao = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
      ];
    };
  };
}
