{
  modules.nixos.gaming = {pkgs, ...}: {
    programs.steam.enable = true;
    programs.gamemode.enable = true;

    environment.systemPackages = [pkgs.faugus-launcher];

    persistence.cache.directories = [
      ".local/share/Steam"
      ".steam"
      ".config/faugus-launcher"
    ];
  };
}
