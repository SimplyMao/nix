{
  modules.nixos.desktop = { pkgs, ... }: {
    environment.systemPackages = [
      pkgs.gpu-screen-recorder-ui
      pkgs.wl-clipboard-rs
      pkgs.playerctl
      pkgs.nautilus
      pkgs.discord
      pkgs.mpv
      pkgs.imv
    ];

    environment.sessionVariables.NIXOS_OZONE_WL = "1";
  };
}
