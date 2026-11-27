{
  hosts.mao = {pkgs, ...}: {
    boot = {
      loader = {
        timeout = 2;
        efi.canTouchEfiVariables = true;
        systemd-boot = {
          enable = true;
          configurationLimit = 5;
        };
      };
      kernelPackages = pkgs.linuxPackages_testing;
    };
  };
}
