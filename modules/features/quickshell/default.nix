{
  moduleWithSystem,
  inputs,
  ...
}: {
  flake.nixosModules.quickshell = moduleWithSystem ({self', ...}: {...}: {
    environment.systemPackages = with self'.packages; [
      quickshell
    ];
  });

  perSystem = {pkgs, ...}: {
    # Bar config is the QML files next to this one
    packages.quickshell = inputs.wrapped.wrappers.quickshell.wrap {
      inherit pkgs;
      configDir = ./.;
      wrapperVariants.qs = {};
    };
  };
}
