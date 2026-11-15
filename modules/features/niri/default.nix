{
  self,
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.niri = moduleWithSystem ({self', ...}: {
    lib,
    config,
    pkgs,
    ...
  }: let
    modules = with self.nixosModules; [
      quickshell
      foot
    ];
  in {
    imports = modules;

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
      package = self'.packages.niri;
    };
  });

  perSystem = {
    pkgs,
    inputs',
    ...
  }: {
    packages.niri = inputs.wrapped.wrappers.niri.wrap {
      inherit pkgs;
      package = inputs'.niri.packages.niri;
      "config.kdl".content = builtins.readFile ./config.kdl;
    };
  };
}
