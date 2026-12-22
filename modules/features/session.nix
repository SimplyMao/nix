{
  modules.nixos.desktop = {
    security.soteria.enable = true;

    hardware = {
      enableAllFirmware = true;

      graphics = {
        enable = true;
        enable32Bit = true;
      };
    };

    services = {
      fwupd.enable = true;
      gvfs.enable = true;
      udisks2.enable = true;
      speechd.enable = false;
    };
  };
}
