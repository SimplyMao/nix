{
  my,
  lib,
  pkgs,
  apps,
  ...
}:
{
  imports = [
    my.mao
    my.nix
    my.locale
    my.network
    my.sound
    my.look
    my.niri
    my.ly
    my.shell
    my.theme
    my.neovim
    my.helium
    my.flea
    my.sunbird
  ];

  hardware = {
    enableRedistributableFirmware = true;
    graphics.enable = true;
  };

  security.soteria.enable = true;

  services = {
    gnome.gnome-keyring.enable = false;
    tailscale.enable = true;
    speechd.enable = false;
    udisks2.enable = true;
    fwupd.enable = true;
    gvfs.enable = true;
    oo7.enable = true;
  };
  xdg.portal.config.niri."org.freedesktop.impl.portal.Secret" = lib.mkForce "oo7-portal";

  programs.appimage.enable = true;
  programs.appimage.binfmt = true;

  programs.gpu-screen-recorder.ui.enable = true;

  environment.systemPackages = [
    pkgs.gnome-control-center
    pkgs.xwayland-satellite
    pkgs.wl-clipboard-rs
    pkgs.playerctl
    pkgs.mpv
    pkgs.imv
  ];
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  programs.foot = {
    enable = true;
    package = apps.foot;
  };
  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "foot.desktop" ];
  };
}
