{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.quickshell
    pkgs.swaybg
  ];
  security.pam.services.quickshell = { };
}
