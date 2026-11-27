{
  modules.nixos.desktop = {
    lib,
    pkgs,
    ...
  }: {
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
      package = pkgs.mao.niri;
    };

    persistence.data.directories = [
      ".local/share/keyrings" # oo7
    ];
  };
}
