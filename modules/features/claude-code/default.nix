{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.claude-code = {
    pkgs,
    lib,
    ...
  }: {
    environment.systemPackages = [pkgs.claude-code];
  };
}
