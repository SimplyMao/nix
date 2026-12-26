{ my, ... }:
{
  imports = [
    my.desktop
    my.gaming
    my.eac
    my.radeon
    my.memory
    my.disk
    my.nixos-core
    ./mao-hardware.nix
  ];

  networking.hostName = "mao";
  nixpkgs.hostPlatform = "x86_64-linux";
  system.stateVersion = "26.05";

  boot.loader = {
    timeout = 2;
    systemd-boot.enable = true;
    systemd-boot.configurationLimit = 5;
    efi.canTouchEfiVariables = true;
  };
}
