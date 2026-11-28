{inputs, ...}: {
  # Dux Shell (bar, launcher, notifications, wallpaper), built from git master.
  # Started by systemd with the niri session.
  modules.nixos.desktop = {
    imports = [inputs.dux-shell.nixosModules.dank-material-shell];

    programs.dank-material-shell = {
      enable = true;
      systemd.enable = true;
    };

    persistence.cache.directories = [
      ".config/DankMaterialShell"
      ".local/state/DankMaterialShell"
    ];
  };
}
