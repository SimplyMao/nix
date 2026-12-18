{
  programs.dconf = {
    enable = true;
    profiles.user.databases = [
      {
        lockAll = false;
        settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
      }
    ];
  };
}
