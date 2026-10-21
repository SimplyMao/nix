{ ... }: {
  flake.nixosModules.user = { ... }: {
    users.users.mao = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
      ];
    };
  };
}
