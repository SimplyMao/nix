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
        # Reuse the frame's nixpkgs instance (overlays, allowUnfree and pkgs.mao
        # already applied) instead of letting nixosSystem evaluate a second one.
        ({ config, ... }: {
          nixpkgs.pkgs = pkgsFor.${config.nixpkgs.hostPlatform.system};
        })
        { system.configurationRevision = build.revision; }
      ];
    }
  ) config.hosts;
}
