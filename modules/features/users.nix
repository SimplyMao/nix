{
  modules.nixos.base = {
    config,
    lib,
    pkgs,
    ...
  }: {
    users.users.${config.preferences.user.name} = {
      isNormalUser = true;
      description = "${config.preferences.user.name}'s account";
      extraGroups = ["wheel" "networkmanager"];
      shell = pkgs.mao.environment;

      # With impermanence /etc/shadow is wiped every boot, so the password
      # hash is read from /persist instead (`mkpasswd > /persist/passwd`).
      hashedPasswordFile = lib.mkIf config.persistence.enable "/persist/passwd";
    };

    systemd.tmpfiles.rules = lib.mkIf config.persistence.enable ["z /persist/passwd 0600 root root - -"];

    # Login managers refuse shells that aren't listed in /etc/shells
    environment.shells = [pkgs.mao.environment];

    security.sudo.extraConfig = ''
      Defaults pwfeedback
    '';
  };
}
