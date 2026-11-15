{
  moduleWithSystem,
  inputs,
  ...
}: {
  flake.nixosModules.mako = moduleWithSystem ({self', ...}: {...}: {
    environment.systemPackages = with self'.packages; [
      mako
    ];
  });

  perSystem = {pkgs, ...}: {
    packages.mako = inputs.wrapped.wrappers.mako.wrap {
      inherit pkgs;
    };
  };
}
