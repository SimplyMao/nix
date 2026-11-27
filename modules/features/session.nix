{
  modules.nixos.desktop = {
    services.upower.enable = true;

    hardware = {
      enableAllFirmware = true;

      bluetooth.enable = true;
      bluetooth.powerOnBoot = true;
    };

    persistence.directories = [
      "/var/lib/bluetooth"
      "/var/lib/upower"
    ];
  };
}
