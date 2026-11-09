{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.user = {
    pkgs,
    lib,
    ...
  }: {
    users.users.mao = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
      ];
    };
  };
}
