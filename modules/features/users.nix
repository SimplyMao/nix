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
    };

    # Login managers refuse shells that aren't listed in /etc/shells
    environment.shells = [pkgs.mao.environment];

    security.sudo.extraConfig = ''
      Defaults pwfeedback
    '';
  };
}
