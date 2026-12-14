{
  inputs,
  config,
  lib,
  pkgsFor,
  build,
  ...
}:
{
  nixosConfigurations = lib.mapAttrs (
    _: module:
    inputs.nixpkgs.lib.nixosSystem {
      modules = [
        module
        ({ config, ... }: {
          nixpkgs.pkgs = pkgsFor.${config.nixpkgs.hostPlatform.system};
        })
        { system.configurationRevision = build.revision; }
      ];
    }
  ) config.hosts;
}
