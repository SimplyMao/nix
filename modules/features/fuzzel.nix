{inputs, ...}: {
  flake.nixosModules.fuzzel = {
    config,
    pkgs,
    ...
  }: let
    c = config.colors;
  in {
    environment.systemPackages = [
      (inputs.wrapped.wrappers.fuzzel.wrap {
        inherit pkgs;
        settings = {
          main = {
            include = "${config.themeDir}/fuzzel.ini";
            prompt = "Search... │ ";
            lines = 8;
            width = 35;
            line-height = 20;
            horizontal-pad = 20;
            vertical-pad = 12;
            inner-pad = 5;
            layer = "overlay";
            terminal = "foot";
            font = "Inter:size=11";
          };
          border = {
            width = 2;
            radius = 10;
          };
        };
      })
    ];

    matugen.templates."fuzzel.ini".text = ''
      [colors]
      background=${c.surface}ff
      text=${c.on_surface_variant}ff
      match=${c.primary}ff
      selection=${c.surface_container_highest}ff
      selection-text=${c.on_surface}ff
      selection-match=${c.primary}ff
      border=${c.outline_variant}ff
    '';
  };
}
