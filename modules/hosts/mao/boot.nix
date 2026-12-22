{
  hosts.mao = {
    boot = {
      loader = {
        timeout = 2;
        efi.canTouchEfiVariables = true;
        systemd-boot = {
          enable = true;
          configurationLimit = 5;
        };
      };
    };
  };
}
