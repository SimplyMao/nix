{
  # oo7: a Rust drop-in for gnome-keyring (Secret Service), unlocked at login by ly
  modules.nixos.desktop = {
    lib,
    pkgs,
    ...
  }: {
    services = {
      oo7.enable = true;
      gnome.gnome-keyring.enable = false;
    };

    security.pam.services.ly.oo7.enable = true;

    xdg.portal.config.niri."org.freedesktop.impl.portal.Secret" = lib.mkForce "oo7";

    environment.systemPackages = [pkgs.oo7];

    persistence.data.directories = [
      ".local/share/keyrings"
    ];
  };
}
