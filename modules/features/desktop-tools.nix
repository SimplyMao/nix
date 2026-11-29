{
  modules.nixos.desktop = { pkgs, ... }: {
    environment.systemPackages = [
      pkgs.wl-clipboard-rs
      pkgs.playerctl
      pkgs.nautilus
      pkgs.yazi
      pkgs.sunshine
      pkgs.discord
      pkgs.mpv
      pkgs.imv
    ];

    environment.sessionVariables.NIXOS_OZONE_WL = "1";
  };
}
