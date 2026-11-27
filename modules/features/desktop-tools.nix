{
  modules.nixos.desktop = {pkgs, ...}: {
    environment.systemPackages = [
      pkgs.nautilus
      pkgs.wl-clipboard-rs
      pkgs.playerctl
      pkgs.mpv
      pkgs.discord
      pkgs.cider-2
    ];

    environment.sessionVariables.NIXOS_OZONE_WL = "1";

    persistence.cache.directories = [
      ".config/discord"
    ];
  };
}
