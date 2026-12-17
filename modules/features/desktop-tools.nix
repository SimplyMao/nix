{
  modules.nixos.desktop = { pkgs, ... }: {
    environment.systemPackages = [
      pkgs.gpu-screen-recorder-ui
      pkgs.wl-clipboard-rs
      pkgs.quickshell
      pkgs.localsend
      pkgs.playerctl
      pkgs.discord
      pkgs.mpv
      pkgs.imv
    ];

    environment.sessionVariables.NIXOS_OZONE_WL = "1";

    # Lets the Quickshell lock screen check your password (/etc/pam.d/quickshell)
    security.pam.services.quickshell = { };
  };
}
