{
  lib,
  pkgs,
  apps,
  theme,
  inputs,
  ...
}:
let
  inherit (inputs.wrapper-modules.lib.generators) toKdl;

  # a node with no arguments, like `tap`
  flag = _: { };
  # a node with properties, like `position x=0 y=0`
  props = props: _: { inherit props; };
  # a bind with options before its action, like `Mod+O repeat=false { toggle-overview; }`
  bind = options: action: _: {
    props = options;
    content = action;
  };
  locked = bind { allow-when-locked = true; };

  workspaces = lib.range 1 9;

  settings = with theme; [
    {
      input = {
        keyboard = {
          repeat-rate = 35;
          repeat-delay = 200;
          xkb.layout = "se";
        };
        touchpad = {
          tap = flag;
          natural-scroll = flag;
          accel-speed = 0.4;
        };
        mouse.accel-profile = "flat";
        tablet.map-to-focused-output = flag;
        focus-follows-mouse = props { max-scroll-amount = "0%"; };
      };
    }
    {
      output = _: {
        props = [ "DP-1" ];
        content = {
          mode = "2560x1440@360";
          scale = 1.25;
          transform = "normal";
          position = props {
            x = 1080;
            y = 300;
          };
          variable-refresh-rate = props { on-demand = true; };
          hot-corners.top-right = flag;
        };
      };
    }
    {
      output = _: {
        props = [ "HDMI-A-1" ];
        content = {
          mode = "1920x1080@60";
          scale = 1;
          transform = "normal";
          position = props {
            x = 0;
            y = 0;
          };
        };
      };
    }
    {
      prefer-no-csd = flag;
      hotkey-overlay.skip-at-startup = flag;
      screenshot-path = "~/Downloads/Screenshot %Y-%m-%d %H-%M-%S.png";
      workspace = "1";
    }
    {
      layout = {
        focus-ring = {
          width = 1;
          active-color = base0E;
          inactive-color = base02;
          urgent-color = base08;
        };
        tab-indicator = {
          width = 6;
          gap = 4;
          active-color = base0E;
          inactive-color = base02;
          urgent-color = base08;
        };
        gaps = 0;
        struts = {
          left = 20;
          right = 20;
          top = 10;
          bottom = 10;
        };
        center-focused-column = "never";
        always-center-single-column = flag;
        default-column-width.proportion = 0.5;
        preset-column-widths = [
          { proportion = 0.5; }
          { proportion = 0.66667; }
          { proportion = 0.85; }
        ];
        preset-window-heights = [
          { proportion = 0.5; }
          { proportion = 0.66667; }
          { proportion = 0.85; }
        ];
      };
    }
    {
      blur = {
        passes = 3;
        offset = 3;
        noise = 2.0e-2;
        saturation = 1.5;
      };
      animations.slowdown = 0.6;
    }
    {
      window-rule = {
        match = props { is-floating = true; };
        geometry-corner-radius = 15;
        clip-to-geometry = true;
        background-effect.xray = false;
      };
    }
    { window-rule.variable-refresh-rate = "fullscreen-only"; }
    {
      window-rule = {
        match = props { app-id = "(?i)^gay\\.vaskel\\.soteria$"; };
        block-out-from = "screen-capture";
      };
    }
    {
      binds = {
        Control_R = {
          press.spawn = [
            "voxtype"
            "record"
            "start"
          ];
          release.spawn = [
            "voxtype"
            "record"
            "stop"
          ];
        };
        "Mod+Space".spawn = [
          "qs"
          "ipc"
          "call"
          "menu"
          "toggle"
        ];
        "Mod+Return".spawn = "foot";
        "Mod+Y".spawn = [
          "foot"
          "nvim"
        ];
        "Mod+E".spawn = "flea";
        "Mod+B".spawn = "helium";
        "Mod+S".screenshot = props { show-pointer = false; };

        "Mod+O" = bind { repeat = false; } { toggle-overview = flag; };
        "Mod+Alt+S".show-hotkey-overlay = flag;
        "Mod+D" = bind { repeat = false; } { close-window = flag; };

        "Mod+H".focus-column-or-monitor-left = flag;
        "Mod+L".focus-column-or-monitor-right = flag;
        "Mod+J".focus-window-or-workspace-down = flag;
        "Mod+K".focus-window-or-workspace-up = flag;
        "Mod+Left".focus-column-or-monitor-left = flag;
        "Mod+Right".focus-column-or-monitor-right = flag;
        "Mod+Down".focus-window-or-workspace-down = flag;
        "Mod+Up".focus-window-or-workspace-up = flag;

        "Mod+Alt+H".move-column-left-or-to-monitor-left = flag;
        "Mod+Alt+L".move-column-right-or-to-monitor-right = flag;
        "Mod+Alt+J".move-window-down-or-to-workspace-down = flag;
        "Mod+Alt+K".move-window-up-or-to-workspace-up = flag;

        "Mod+MouseForward".focus-workspace-up = flag;
        "Mod+MouseBack".focus-workspace-down = flag;
        "Mod+Alt+MouseForward".move-column-to-workspace-up = flag;
        "Mod+Alt+MouseBack".move-column-to-workspace-down = flag;

        "Mod+WheelScrollUp".focus-column-left = flag;
        "Mod+WheelScrollDown".focus-column-right = flag;
        "Mod+Alt+WheelScrollUp".move-column-left = flag;
        "Mod+Alt+WheelScrollDown".move-column-right = flag;

        "Mod+N".consume-or-expel-window-left = flag;
        "Mod+M".consume-or-expel-window-right = flag;
        "Mod+Alt+N".consume-window-into-column = flag;
        "Mod+Alt+M".expel-window-from-column = flag;

        "Mod+T".toggle-column-tabbed-display = flag;
        "Mod+R".switch-preset-column-width = flag;
        "Mod+Alt+R".switch-preset-window-height = flag;

        "Mod+F".maximize-column = flag;
        "Mod+Alt+F".fullscreen-window = flag;
        "Mod+Shift+F".maximize-window-to-edges = flag;
        "Mod+G".expand-column-to-available-width = flag;

        "Mod+C".center-column = flag;
        "Mod+Alt+C".center-visible-columns = flag;
        "Mod+V".toggle-window-floating = flag;
        "Mod+Alt+V".switch-focus-between-floating-and-tiling = flag;

        "Mod+U".set-column-width = "-10%";
        "Mod+I".set-column-width = "+10%";
        "Mod+Alt+U".set-window-height = "-10%";
        "Mod+Alt+I".set-window-height = "+10%";

        XF86AudioRaiseVolume = locked { spawn-sh = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1+ -l 1.0"; };
        XF86AudioLowerVolume = locked { spawn-sh = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1-"; };
        XF86AudioMute = locked { spawn-sh = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"; };
        XF86AudioMicMute = locked { spawn-sh = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"; };
        XF86AudioPlay = locked { spawn-sh = "playerctl play-pause"; };
        XF86AudioPause = locked { spawn-sh = "playerctl play-pause"; };
        XF86AudioStop = locked { spawn-sh = "playerctl stop"; };
        XF86AudioPrev = locked { spawn-sh = "playerctl previous"; };
        XF86AudioNext = locked { spawn-sh = "playerctl next"; };

        XF86MonBrightnessUp = locked {
          spawn = [
            "brightnessctl"
            "--class=backlight"
            "set"
            "+10%"
          ];
        };
        XF86MonBrightnessDown = locked {
          spawn = [
            "brightnessctl"
            "--class=backlight"
            "set"
            "10%-"
          ];
        };
      }
      // lib.listToAttrs (
        map (n: {
          name = "Mod+${toString n}";
          value.focus-workspace = props [
            n
            { skip-animation = true; }
          ];
        }) workspaces
      )
      // lib.listToAttrs (
        map (n: {
          name = "Mod+Alt+${toString n}";
          value.move-column-to-workspace = n;
        }) workspaces
      );
    }
  ];

  # niri parses KDL v1 (`true`, not v2's `#true`); toKdl defaults to v2
  text = pkgs.writeText "config.kdl" (toKdl (_: {
    version = 1;
    content = settings;
  }));

  checked = pkgs.runCommand "config.kdl" { } ''
    HOME=$TMPDIR ${lib.getExe apps.niri} validate -c ${text}
    cp ${text} $out
  '';
in
{
  programs.niri = {
    enable = true;
    package = apps.niri;
    useNautilus = false;
  };
  environment.etc."niri/config.kdl".source = checked;

  systemd.user.services.niri-reload = {
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    restartTriggers = [ checked ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${lib.getExe apps.niri} msg action load-config-file";
    };
  };

  # niri-flake's binary cache for niri-unstable on x86_64 (see apps/niri.nix)
  nix.settings = {
    extra-substituters = [ "https://niri-epireyn.cachix.org" ];
    extra-trusted-public-keys = [
      "niri-epireyn.cachix.org-1:tlVyFN7CtsDT+ZcLPS+ekFWeT1X6X4OqvWqbBMyIzFA="
    ];
  };

  environment.systemPackages = [ pkgs.xwayland-satellite ];
}
