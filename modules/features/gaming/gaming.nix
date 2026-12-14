{
  modules.nixos.gaming = { pkgs, ... }: {
    programs.steam.enable = true;
    programs.gamemode.enable = true;

    environment.systemPackages = [
      pkgs.faugus-launcher
      pkgs.epic-games-launcher
    ];
  };
}
