{
  moduleWithSystem,
  inputs,
  ...
}: {
  flake.nixosModules.mako = moduleWithSystem ({self', ...}: {config, ...}: let
    c = config.colors;
  in {
    environment.systemPackages = with self'.packages; [
      mako
    ];

    matugen.templates.mako = {
      text = ''
        background-color=#${c.surface_container}
        text-color=#${c.on_surface}
        border-color=#${c.primary}
        progress-color=over #${c.primary_container}

        [urgency=high]
        border-color=#${c.error}
      '';
      reload = "makoctl reload";
    };
  });

  perSystem = {
    pkgs,
    themeDir,
    ...
  }: {
    packages.mako = inputs.wrapped.wrappers.mako.wrap {
      inherit pkgs;
      settings.include = "${themeDir}/mako";
    };
  };
}
