{moduleWithSystem, ...}: {
  flake.nixosModules.colors = moduleWithSystem (
    {themeDir, ...}: {
      config,
      lib,
      pkgs,
      ...
    }: let
      # Blended into the wallpaper's palette for the ANSI colors; matugen's base16 output is muddy.
      customColors = {
        red = "#e06c75";
        green = "#98c379";
        yellow = "#e5c07b";
        blue = "#61afef";
        magenta = "#c678dd";
        cyan = "#56b6c2";
      };

      colorNames =
        [
          "background"
          "error"
          "error_container"
          "inverse_on_surface"
          "inverse_primary"
          "inverse_surface"
          "on_background"
          "on_error"
          "on_error_container"
          "on_primary"
          "on_primary_container"
          "on_primary_fixed"
          "on_primary_fixed_variant"
          "on_secondary"
          "on_secondary_container"
          "on_secondary_fixed"
          "on_secondary_fixed_variant"
          "on_surface"
          "on_surface_variant"
          "on_tertiary"
          "on_tertiary_container"
          "on_tertiary_fixed"
          "on_tertiary_fixed_variant"
          "outline"
          "outline_variant"
          "primary"
          "primary_container"
          "primary_fixed"
          "primary_fixed_dim"
          "scrim"
          "secondary"
          "secondary_container"
          "secondary_fixed"
          "secondary_fixed_dim"
          "shadow"
          "source_color"
          "surface"
          "surface_bright"
          "surface_container"
          "surface_container_high"
          "surface_container_highest"
          "surface_container_low"
          "surface_container_lowest"
          "surface_dim"
          "surface_tint"
          "surface_variant"
          "tertiary"
          "tertiary_container"
          "tertiary_fixed"
          "tertiary_fixed_dim"
        ]
        ++ lib.concatMap (c: [
          c
          "on_${c}"
          "${c}_container"
          "on_${c}_container"
        ]) (lib.attrNames customColors);

      cfg = config.matugen;

      matugenConfig = (pkgs.formats.toml {}).generate "matugen.toml" {
        templates =
          lib.mapAttrs (name: t: {
            input_path = pkgs.writeText "${name}-template" t.text;
            output_path = t.output;
          })
          cfg.templates;
        config.custom_colors =
          lib.mapAttrs (_: color: {
            inherit color;
            blend = true;
          })
          customColors;
      };

      theme = pkgs.writeShellApplication {
        name = "theme";
        runtimeInputs = with pkgs; [
          matugen
          coreutils
        ];
        text = ''
          state=${themeDir}
          restore=

          case "''${1-}" in
            --restore)
              # At login: regenerate from the last wallpaper, so template changes from a rebuild apply.
              restore=1
              wall=$(readlink -f "$state/wallpaper" || true)
              [ -f "$wall" ] || wall=${cfg.defaultWallpaper}
              ;;
            "")
              # The bar's wallpaper picker calls back into `theme <path>`.
              exec qs ipc call launcher wallpapers
              ;;
            *)
              wall=$(realpath "$1")
              ;;
          esac

          mkdir -p "$state"
          ln -sfn "$wall" "$state/wallpaper"

          [ -n "$restore" ] || awww img "$state/wallpaper" --transition-type random --transition-fps 120 &
          matugen image "$wall" -c ${matugenConfig} --prefer saturation -m dark -q
          [ -z "$restore" ] || exit 0

          ${lib.concatMapStrings (t: "(${t.reload}) || true\n") (
            lib.filter (t: t.reload != "") (lib.attrValues cfg.templates)
          )}
          wait
        '';
      };
    in {
      options = {
        themeDir = lib.mkOption {
          type = lib.types.str;
          readOnly = true;
          description = "Where matugen writes the generated theme files at runtime.";
        };

        colors = lib.mkOption {
          type = lib.types.attrsOf lib.types.str;
          readOnly = true;
          description = ''
            Matugen expressions for the Material You colors, rendering to hex without a leading #.
            They only mean something inside `matugen.templates`.
          '';
        };

        terminalColors = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          readOnly = true;
          description = "The 16 ANSI colors, as entries of `colors`.";
        };

        matugen = {
          defaultWallpaper = lib.mkOption {
            type = lib.types.path;
            default = ../../../walls/ascii.png;
            description = "Wallpaper used until one is picked with `theme`.";
          };

          templates = lib.mkOption {
            default = {};
            description = "Matugen templates, rendered by `theme` whenever the wallpaper changes.";
            type = lib.types.attrsOf (
              lib.types.submodule (
                {name, ...}: {
                  options = {
                    text = lib.mkOption {
                      type = lib.types.lines;
                      description = "Template source; see the top-level `colors` option.";
                    };
                    output = lib.mkOption {
                      type = lib.types.str;
                      default = "${themeDir}/${name}";
                      description = "Where the rendered template is written.";
                    };
                    reload = lib.mkOption {
                      type = lib.types.lines;
                      default = "";
                      description = "Shell commands that make running programs pick up the new file.";
                    };
                  };
                }
              )
            );
          };
        };
      };

      config = {
        inherit themeDir;

        colors = lib.genAttrs colorNames (name: "{{colors.${name}.default.hex_stripped}}");

        terminalColors = with config.colors; [
          surface_container_highest
          red
          green
          yellow
          blue
          magenta
          cyan
          on_surface_variant
          outline
          on_red_container
          on_green_container
          on_yellow_container
          on_blue_container
          on_magenta_container
          on_cyan_container
          on_surface
        ];

        environment.systemPackages = [theme];

        # Render the templates before niri starts, so the files it and the apps include exist.
        systemd.user.services.theme-restore = {
          description = "Generate the color scheme from the current wallpaper";
          wantedBy = ["graphical-session-pre.target"];
          before = ["graphical-session-pre.target"];
          serviceConfig = {
            Type = "oneshot";
            ExecStart = "${lib.getExe theme} --restore";
          };
        };
      };
    }
  );
}
