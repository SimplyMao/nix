{
  # Noctalia shell (bar, launcher, notifications, wallpaper), from nixpkgs.
  # Started by systemd with the niri session.
  modules.nixos.desktop = {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
    };
  };
}
