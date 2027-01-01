{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.adw-gtk3
    pkgs.phinger-cursors
  ];

  programs.dconf.profiles.user.databases = [
    {
      settings."org/gnome/desktop/interface" = {
        gtk-theme = "adw-gtk3-dark";
        color-scheme = "prefer-dark";
        cursor-theme = "phinger-cursors-dark";
      };
    }
  ];
}
