{ ... }: {
  flake.nixosModules.git = { ... }: {
    programs.git = {
      enable = true;
      config.user = {
        name = "SimplyMao";
        email = "maoirymden@proton.me";
      };
    };
  };
}
