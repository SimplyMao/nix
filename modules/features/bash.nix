{ ... }: {
  flake.nixosModules.bash = { ... }: {
    environment = {
      localBinInPath = true;
      variables = {
        EDITOR = "nvim";
        VISUAL = "nvim";
      };
    };

    programs.bash = {
      enable = true;
      promptInit = ''
        PS1='\w λ '
      '';
    };
  };
}
