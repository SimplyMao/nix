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

    # git (and jj, which shells out to it) keeps HTTPS logins in oo7.
    # Written to /etc/gitconfig.
    programs.git = {
      enable = true;
      config.credential.helper = "${pkgs.gitFull}/bin/git-credential-libsecret";
    };
  };
}
