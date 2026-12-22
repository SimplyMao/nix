{
  modules.nixos.desktop = {
    # polkit itself comes from programs.niri; soteria is the agent for it
    security.soteria.enable = true;

    hardware = {
      enableAllFirmware = true;
      # 32-bit graphics come from programs.steam in gaming.nix
      graphics.enable = true;
    };

    services = {
      fwupd.enable = true;
      gvfs.enable = true;
      udisks2.enable = true;
      speechd.enable = false;
    };
  };
}
