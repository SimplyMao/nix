{ inputs, ... }: {
  flake.nixosModules.niri =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    let
      c = config.colors;
    in
    {
      security = {
        polkit.enable = true;
        soteria.enable = true;
        pam.services.ly.oo7.enable = true;
      };

      services = {
        oo7.enable = true;
        gnome.gnome-keyring.enable = false;

        displayManager.ly = {
          enable = true;
          x11Support = false;
          settings = {
            hide_version_string = true;
            hide_key_hints = true;
            bigclock = "en";
            bigclock_12hr = false;
            session_log = ".ly-session.log";
          };
        };
      };

      xdg.portal.config.niri."org.freedesktop.impl.portal.Secret" = lib.mkForce "oo7";

      environment.sessionVariables.NIXOS_OZONE_WL = "1";

      environment.systemPackages = with pkgs; [
        xwayland-satellite
        wl-clipboard-rs
        playerctl
        nautilus
        awww
        oo7
      ];

      programs.niri = {
        enable = true;
        package = inputs.wrapped.wrappers.niri.wrap {
          inherit pkgs;
          package = inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.niri;
          "config.kdl".content = ''
            input {
              keyboard {
                repeat-rate 35
                repeat-delay 200
                xkb { layout "se"; }
              }
              mouse
              warp-mouse-to-focus
              focus-follows-mouse max-scroll-amount="95%"
            }

            output "DP-1" {
              mode "2560x1440@360"
              scale 1.25
              transform "normal"
              position x=1080 y=300
              variable-refresh-rate on-demand=true
            }

            output "HDMI-A-1" {
              mode "1920x1080@60"
              scale 1
              transform "90"
              position x=0 y=0
            }

            layout {
              gaps 0
              struts {
                left 20
                right 20
                top 5
                bottom 10
              }
              center-focused-column "never"
              always-center-single-column
              default-column-width { proportion 0.5; }
              preset-column-widths {
                proportion 0.4
                proportion 0.5
                proportion 0.6
                proportion 0.75
              }
              preset-window-heights {
                proportion 0.4
                proportion 0.5
                proportion 0.6
                proportion 0.75
              }

              focus-ring {
                width 1.2
              }

              border { off; }
              shadow { off; }

              tab-indicator {
                gap 6
                width 6
                place-within-column
              }
            }

            overview {
              zoom 0.5
            }

            gestures {
              hot-corners { top-right; }
            }

            spawn-sh-at-startup "awww-daemon & until awww query >/dev/null 2>&1; do sleep 0.1; done; awww img ${config.themeDir}/wallpaper"
            spawn-at-startup "qs"

            prefer-no-csd
            hotkey-overlay { skip-at-startup; }
            screenshot-path "~/Downloads/Screenshot %Y-%m-%d %H-%M-%S.png"

            workspace "1"

            window-rule {
              variable-refresh-rate "fullscreen-only"
            }

            window-rule {
              match is-floating=true
              geometry-corner-radius 15
              clip-to-geometry true
              background-effect {
                xray false
              }
            }

            blur {
              passes 3
              offset 3
              noise 0.02
              saturation 1.5
            }

            binds {
              Mod+Space { spawn "qs" "ipc" "call" "launcher" "toggle"; }
              Mod+Return { spawn "foot"; }
              Mod+Y { spawn "foot" "-e" "yazi"; }
              Mod+E { spawn "nautilus"; }
              Mod+B { spawn "helium"; }
              Mod+W { spawn "qs" "ipc" "call" "launcher" "wallpapers"; }
              Mod+S { screenshot show-pointer=false; }
              Mod+O repeat=false { toggle-overview; }
              Mod+Alt+S { show-hotkey-overlay; }
              Mod+D repeat=false { close-window; }

              Mod+H { focus-column-or-monitor-left; }
              Mod+L { focus-column-or-monitor-right; }
              Mod+J { focus-window-or-workspace-down; }
              Mod+K { focus-window-or-workspace-up; }
              Mod+Alt+H { move-column-left-or-to-monitor-left; }
              Mod+Alt+L { move-column-right-or-to-monitor-right; }
              Mod+Alt+J { move-window-down-or-to-workspace-down; }
              Mod+Alt+K { move-window-up-or-to-workspace-up; }
              Mod+MouseForward { focus-workspace-up; }
              Mod+MouseBack { focus-workspace-down; }
              Mod+Alt+MouseForward { move-column-to-workspace-up; }
              Mod+Alt+MouseBack { move-column-to-workspace-down; }
              Mod+WheelScrollUp { focus-column-left; }
              Mod+WheelScrollDown { focus-column-right; }
              Mod+Alt+WheelScrollUp { move-column-left; }
              Mod+Alt+WheelScrollDown { move-column-right; }

              Mod+1 { focus-workspace 1; }
              Mod+2 { focus-workspace 2; }
              Mod+3 { focus-workspace 3; }
              Mod+4 { focus-workspace 4; }
              Mod+5 { focus-workspace 5; }
              Mod+6 { focus-workspace 6; }
              Mod+7 { focus-workspace 7; }
              Mod+8 { focus-workspace 8; }
              Mod+9 { focus-workspace 9; }
              Mod+Alt+1 { move-column-to-workspace 1; }
              Mod+Alt+2 { move-column-to-workspace 2; }
              Mod+Alt+3 { move-column-to-workspace 3; }
              Mod+Alt+4 { move-column-to-workspace 4; }
              Mod+Alt+5 { move-column-to-workspace 5; }
              Mod+Alt+6 { move-column-to-workspace 6; }
              Mod+Alt+7 { move-column-to-workspace 7; }
              Mod+Alt+8 { move-column-to-workspace 8; }
              Mod+Alt+9 { move-column-to-workspace 9; }

              Mod+N { consume-or-expel-window-left; }
              Mod+M { consume-or-expel-window-right; }
              Mod+T { toggle-column-tabbed-display; }
              Mod+R { switch-preset-column-width; }
              Mod+Alt+R { switch-preset-window-height; }
              Mod+F { maximize-column; }
              Mod+Alt+F { fullscreen-window; }
              Mod+Shift+F { maximize-window-to-edges; }
              Mod+G { expand-column-to-available-width; }
              Mod+C { center-column; }
              Mod+Alt+C { center-visible-columns; }
              Mod+V { toggle-window-floating; }
              Mod+Alt+V { switch-focus-between-floating-and-tiling; }
              Mod+U { set-column-width "-10%"; }
              Mod+I { set-column-width "+10%"; }
              Mod+Alt+U { set-window-height "-10%"; }
              Mod+Alt+I { set-window-height "+10%"; }

              XF86AudioRaiseVolume allow-when-locked=true { spawn-sh "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1+ -l 1.0"; }
              XF86AudioLowerVolume allow-when-locked=true { spawn-sh "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1-"; }
              XF86AudioMute        allow-when-locked=true { spawn-sh "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"; }
              XF86AudioMicMute     allow-when-locked=true { spawn-sh "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"; }
              XF86AudioPlay        allow-when-locked=true { spawn-sh "playerctl play-pause"; }
              XF86AudioPause       allow-when-locked=true { spawn-sh "playerctl play-pause"; }
              XF86AudioStop        allow-when-locked=true { spawn-sh "playerctl stop"; }
              XF86AudioPrev        allow-when-locked=true { spawn-sh "playerctl previous"; }
              XF86AudioNext        allow-when-locked=true { spawn-sh "playerctl next"; }
            }

            animations {
              on
            }

            include optional=true "${config.themeDir}/niri.kdl"
          '';
        };
      };

      matugen.templates."niri.kdl".text = ''
        layout {
          focus-ring {
            active-color "#${c.primary}"
            inactive-color "#${c.outline_variant}"
            urgent-color "#${c.error}"
          }

          tab-indicator {
            active-color "#${c.primary}"
            inactive-color "#${c.outline_variant}"
            urgent-color "#${c.error}"
          }
        }

        overview {
          backdrop-color "#${c.surface}"
        }
      '';
    };
}
