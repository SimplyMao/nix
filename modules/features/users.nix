{
  modules.nixos.base =
    {
      config,
      pkgs,
      ...
    }:
    {
      users.users.${config.preferences.user.name} = {
        isNormalUser = true;
        description = "${config.preferences.user.name}'s account";
        extraGroups = [
          "wheel"
          "networkmanager"
        ];
        shell = pkgs.mao.environment;
        hashedPassword = "$y$j9T$a8S.tTj.DnuLKaTo3nqXh.$QFKbktV6Buut5MNrAJjJ/aIJSw0xWmUjHTs0kimhaHB";
      };

      environment.shells = [ pkgs.mao.environment ];

      security.sudo.extraConfig = ''
        Defaults pwfeedback
      '';
    };
}
