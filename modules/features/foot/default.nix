{
  moduleWithSystem,
  inputs,
  ...
}: {
  flake.nixosModules.foot = moduleWithSystem ({self', ...}: {...}: {
    programs.foot = {
      enable = true;
      package = self'.packages.foot;
    };

    xdg.terminal-exec = {
      enable = true;
      settings.default = ["foot.desktop"];
    };
  });

  perSystem = {pkgs, ...}: {
    # Foot wrapped with its config
    packages.foot = inputs.wrapped.wrappers.foot.wrap {
      inherit pkgs;
      settings = {
        main = {
          font = "JetBrainsMono Nerd Font Mono:size=17";
          pad = "10x10";
        };
        colors-dark = {
          alpha = "0.85";
          alpha-mode = "all";
          blur = true;
        };
      };
    };
  };
}
