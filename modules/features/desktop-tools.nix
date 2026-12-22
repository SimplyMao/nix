{
  modules.nixos.desktop = { pkgs, ... }: {
    environment.systemPackages = [
      pkgs.gpu-screen-recorder-ui
      pkgs.wl-clipboard-rs
      pkgs.quickshell
      pkgs.playerctl
      pkgs.brightnessctl
      pkgs.mpv
      pkgs.imv
    ];

    environment.sessionVariables.NIXOS_OZONE_WL = "1";

    security.pam.services.quickshell = { };
  };
}
