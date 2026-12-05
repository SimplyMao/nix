{
  modules.nixos.gaming = { pkgs, ... }: {
    programs.steam.enable = true;
    programs.gamemode.enable = true;

    environment.sessionVariables.EGL_DISABLE_SELF_UPDATE = "1";

    environment.systemPackages = [
      pkgs.faugus-launcher
      pkgs.epic-games-launcher
    ];
  };
}
