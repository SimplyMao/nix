{
  moduleWithSystem,
  inputs,
  ...
}: {
  flake.nixosModules.quickshell = moduleWithSystem ({self', ...}: {
    config,
    lib,
    ...
  }: let
    c = config.colors;
  in {
    environment.systemPackages = with self'.packages; [
      quickshell
    ];

    matugen.templates."quickshell.json".text = builtins.toJSON (
      lib.genAttrs [
        "surface"
        "surface_container_highest"
        "on_surface"
        "on_surface_variant"
        "outline_variant"
        "primary"
        "on_primary"
        "error"
        "on_error"
      ] (name: "#${c.${name}}")
    );
  });

  perSystem = {
    pkgs,
    themeDir,
    ...
  }: {
    # Bar config is the QML files next to this one
    packages.quickshell = inputs.wrapped.wrappers.quickshell.wrap {
      inherit pkgs;
      configDir = ./.;
      env.QS_THEME_DIR = themeDir;
      wrapperVariants.qs = {};
    };
  };
}
