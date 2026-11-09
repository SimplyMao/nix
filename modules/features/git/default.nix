{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.git = {
    pkgs,
    lib,
    ...
  }: {
    programs.git = {
      enable = true;
      config.user = {
        name = "SimplyMao";
        email = "maoirymden@proton.me";
      };
    };
  };
}
