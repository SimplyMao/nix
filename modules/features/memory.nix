{
  modules.nixos.base = {
    systemd.oomd = {
      enableRootSlice = true;
      enableUserSlices = true;
    };

    zramSwap = {
      enable = true;
      algorithm = "zstd";
      memoryPercent = 50;
      priority = 100;
    };

    services.journald.settings.Journal = {
      SystemMaxUse = "100M";
      RuntimeMaxUse = "32M";
    };
  };
}
