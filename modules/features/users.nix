{
  modules.nixos.base = {
    config,
    pkgs,
    ...
  }: {
    users.users.${config.preferences.user.name} = {
      isNormalUser = true;
      description = "${config.preferences.user.name}'s account";
      extraGroups = ["wheel" "networkmanager"];
      shell = pkgs.mao.environment;
      # yescrypt hash (`mkpasswd -m yescrypt`). Only applied when the user is
      # created, so `passwd` still works afterwards.
      hashedPassword = "$y$j9T$a8S.tTj.DnuLKaTo3nqXh.$QFKbktV6Buut5MNrAJjJ/aIJSw0xWmUjHTs0kimhaHB";
    };

    # Login managers refuse shells that aren't listed in /etc/shells
    environment.shells = [pkgs.mao.environment];

    security.sudo.extraConfig = ''
      Defaults pwfeedback
    '';
  };
}
