{
  modules.nixos.desktop = { pkgs, ... }: {
    environment.systemPackages = [
      pkgs.adw-gtk3
    ];

    # dconf itself is enabled by programs.niri
    programs.dconf = {
      profiles.user.databases = [
        {
          settings."org/gnome/desktop/interface" = {
            color-scheme = "prefer-dark";
            gtk-theme = "adw-gtk3-dark";
          };
        }
      ];
    };
  };
}
