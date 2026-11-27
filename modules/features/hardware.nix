{
  # Hardware support every machine gets; per-machine hardware lives in hosts/<name>/
  modules.nixos.base = {
    hardware.enableRedistributableFirmware = true;

    services = {
      fstrim.enable = true;
      fwupd.enable = true;
      gvfs.enable = true;
      udisks2.enable = true;
      speechd.enable = false;
    };
  };
}
