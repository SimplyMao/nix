{ inputs, ... }: {
  flake.nixosModules.quickshell =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      c = config.colors;
    in
    {
      environment.systemPackages = [
        (inputs.wrapped.wrappers.quickshell.wrap {
          inherit pkgs;
          configDir = ./quickshell;
          env.QS_THEME_DIR = config.themeDir;
          wrapperVariants.qs = { };
        })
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
    };
}
