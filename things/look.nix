{ pkgs, ... }:
{
  environment.systemPackages = [ pkgs.adw-gtk3 ];

  # dconf itself is enabled by programs.niri
  programs.dconf.profiles.user.databases = [
    {
      settings."org/gnome/desktop/interface" = {
        gtk-theme = "adw-gtk3-dark";
        color-scheme = "prefer-dark";
      };
    }
  ];
}
