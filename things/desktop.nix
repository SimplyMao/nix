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
    my.voxtype
  ];

  hardware = {
    # not enableAllFirmware: its extras are Mac webcam, Broadcom and Xbox dongle firmware
    enableRedistributableFirmware = true;
    # 32-bit graphics come from programs.steam in gaming.nix
    graphics.enable = true;
  };

  # polkit itself comes from programs.niri; soteria is the agent for it
  security.soteria.enable = true;
  security.pam.services.ly.oo7.enable = true;

  services = {
    udisks2.enable = true;
    gvfs.enable = true;
    fwupd.enable = true;
    speechd.enable = false;
    oo7.enable = true;
    gnome.gnome-keyring.enable = false;
  };
  xdg.portal.config.niri."org.freedesktop.impl.portal.Secret" = lib.mkForce "oo7";

  programs.appimage.enable = true;
  programs.appimage.binfmt = true;

  environment.systemPackages = [
    pkgs.gpu-screen-recorder-ui
    pkgs.wl-clipboard-rs
    pkgs.playerctl
    pkgs.brightnessctl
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
