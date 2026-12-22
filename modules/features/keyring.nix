{
  modules.nixos.desktop =
    { lib, ... }:
    {
      services = {
        oo7.enable = true;
        gnome.gnome-keyring.enable = false;
      };

      security.pam.services.ly.oo7.enable = true;

      xdg.portal.config.niri."org.freedesktop.impl.portal.Secret" = lib.mkForce "oo7";
    };
}
