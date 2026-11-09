{
  moduleWithSystem,
  inputs,
  ...
}: {
  flake.nixosModules.foot = moduleWithSystem ({self', ...}: {
    config,
    lib,
    ...
  }: let
    c = config.colors;
    ansi = config.terminalColors;
    dir = config.themeDir;
  in {
    programs.foot = {
      enable = true;
      package = self'.packages.foot;
    };

    matugen.templates = {
      "foot.ini".text = lib.generators.toINI {} {
        colors-dark =
          {
            background = c.surface;
            foreground = c.on_surface;
            selection-background = c.primary_container;
            selection-foreground = c.on_primary_container;
            cursor = "${c.on_primary} ${c.primary}";
          }
          // lib.listToAttrs (
            lib.imap0 (
              i: color:
                lib.nameValuePair (
                  if i < 8
                  then "regular${toString i}"
                  else "bright${toString (i - 8)}"
                )
                color
            )
            ansi
          );
      };

      foot-osc = {
        text = lib.concatLines (
          lib.imap0 (i: color: "4;${toString i};#${color}") ansi
          ++ [
            "10;#${c.on_surface}"
            "11;#${c.surface}"
            "12;#${c.primary}"
            "17;#${c.primary_container}"
            "19;#${c.on_primary_container}"
          ]
        );
        reload = ''
          seq=$(while read -r s; do printf '\033]%s\a' "$s"; done < ${dir}/foot-osc)
          for tty in /dev/pts/[0-9]*; do
            [ -O "$tty" ] && printf %s "$seq" 2>/dev/null > "$tty" || true
          done
        '';
      };
    };

    xdg.terminal-exec = {
      enable = true;
      settings.default = ["foot.desktop"];
    };
  });

  perSystem = {
    pkgs,
    themeDir,
    ...
  }: {
    # Foot wrapped with its config; colors come from the generated theme file
    packages.foot = inputs.wrapped.wrappers.foot.wrap {
      inherit pkgs;
      settings = {
        main = {
          include = "${themeDir}/foot.ini";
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
