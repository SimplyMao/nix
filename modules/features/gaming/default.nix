{
  self,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.gaming = moduleWithSystem (
    {...}: {pkgs, ...}: {
      programs.steam.enable = true;
      programs.gamemode.enable = true;

      environment.systemPackages = with pkgs; [
        faugus-launcher
      ];
    }
  );
}
