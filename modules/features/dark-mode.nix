{
  modules.nixos.desktop = {
    # Qt apps read Noctalia's generated palette through qt5ct/qt6ct
    qt = {
      enable = true;
      platformTheme = "qt5ct";
    };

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
