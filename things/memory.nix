{
  zramSwap = {
    enable = true;
    priority = 100;
  };

  systemd.oomd = {
    enableRootSlice = true;
    enableUserSlices = true;
  };
}
