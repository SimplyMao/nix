{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.bootloader = {
    pkgs,
    lib,
    ...
  }: {
    boot = {
      loader = {
        timeout = 2;
        efi.canTouchEfiVariables = true;
        systemd-boot = {
          enable = true;
          # /boot is only 196M and each kernel+initrd is ~83M
          configurationLimit = 2;
        };
      };
      plymouth.enable = true;
      kernelPackages = pkgs.linuxPackages_testing;
    };
  };
}
