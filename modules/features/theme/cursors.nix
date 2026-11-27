{
  # Bibata Modern Ice
  modules.nixos.desktop = {
    pkgs,
    lib,
    ...
  }: {
    environment.systemPackages = [pkgs.bibata-cursors];

    environment.variables = {
      XCURSOR_THEME = "Bibata-Modern-Ice";
      XCURSOR_SIZE = "20";
    };

    programs.dconf.profiles.user.databases = [
      {
        lockAll = false;
        settings."org/gnome/desktop/interface" = {
          cursor-theme = "Bibata-Modern-Ice";
          cursor-size = lib.gvariant.mkInt32 20;
        };
      }
    ];
  };
}
