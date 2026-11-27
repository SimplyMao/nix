{
  modules.nixos.desktop = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      discord
      cider-2
      mpv
    ];

    persistence.cache.directories = [
      ".config/discord"
    ];
  };
}
