{
  modules.nixos.desktop = {
    security.polkit.enable = true;
    security.soteria.enable = true;

    hardware = {
      enableAllFirmware = true; # includes all redistributable firmware too

      graphics = {
        enable = true;
        enable32Bit = true;
      };
    };

    services = {
      fstrim.enable = true;
      fwupd.enable = true;
      gvfs.enable = true;
      udisks2.enable = true;
      speechd.enable = false;
    };
  };
}
