{
  # Default GTK theme (Adwaita) in dark mode
  modules.nixos.desktop = {
    programs.dconf = {
      enable = true;
      profiles.user.databases = [
        {
          lockAll = false;
          settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
        }
      ];
    };
  };
}
