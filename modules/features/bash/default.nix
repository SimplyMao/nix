{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.bash = {
    pkgs,
    lib,
    ...
  }: {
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
