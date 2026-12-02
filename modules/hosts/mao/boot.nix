{
  hosts.mao = { pkgs, ... }: {
    boot = {
      kernelPackages = pkgs.linuxPackages_testing;

      loader = {
        timeout = 2;
        efi.canTouchEfiVariables = true;
        systemd-boot = {
          enable = true;
          configurationLimit = 5;
        };
      };
    };

    programs.appimage.enable = true;
    programs.appimage.binfmt = true;
  };
}
