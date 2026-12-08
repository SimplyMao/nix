{
  modules.nixos.desktop = { pkgs, ... }: {
    environment.systemPackages = [
      pkgs.wl-clipboard-rs
      pkgs.playerctl
      pkgs.nautilus
      pkgs.sunshine
      pkgs.discord
      pkgs.gpu-screen-recorder-ui
      pkgs.mpv
      pkgs.imv
    ];

    environment.sessionVariables.NIXOS_OZONE_WL = "1";
  };
}
