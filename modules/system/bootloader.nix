{ ... }: {
  flake.nixosModules.bootloader = { pkgs, ... }: {
    boot = {
      loader = {
        timeout = 2;
        efi = {
          canTouchEfiVariables = true;
        };
        systemd-boot = {
          enable = true;
        };
      };
      plymouth.enable = true;
      kernelPackages = pkgs.linuxPackages_testing;
    };
  };
}
