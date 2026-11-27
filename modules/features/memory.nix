{
  modules.nixos.base = {
    # Kill the runaway app instead of freezing when memory runs out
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
  };
}
