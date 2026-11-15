{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.hardware = {
    pkgs,
    lib,
    ...
  }: {
    hardware = {
      enableRedistributableFirmware = true;
    };

    services = {
      fstrim.enable = true;
      fwupd.enable = true;
      gvfs.enable = true;
      udisks2.enable = true;
      speechd.enable = false;
    };

    zramSwap = {
      enable = true;
      algorithm = "zstd";
      memoryPercent = 50;
      priority = 100;
    };
  };
}
