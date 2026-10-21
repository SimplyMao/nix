{ inputs, ... }: {
  flake.nixosModules.mako =
    {
      config,
      pkgs,
      ...
    }:
    let
      c = config.colors;
    in
    {
      environment.systemPackages = [
        (inputs.wrapped.wrappers.mako.wrap {
          inherit pkgs;
          settings.include = "${config.themeDir}/mako";
        })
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
    };
}
