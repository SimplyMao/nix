{
  modules.nixos.base = {
    environment.localBinInPath = true;

    programs.bash = {
      enable = true;
      promptInit = ''
        PS1='\w λ '
      '';
    };

    programs.nano.enable = false;
  };
}
