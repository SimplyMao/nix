{
  modules.nixos.desktop = {pkgs, ...}: {
    security.soteria.enable = true;

    services = {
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

    environment.sessionVariables.NIXOS_OZONE_WL = "1";

    environment.systemPackages = with pkgs; [
      xwayland-satellite
      wl-clipboard-rs
      playerctl
      nautilus
      awww
    ];

    programs.niri = {
      enable = true;
      package = pkgs.mao.niri;
    };
  };
}
