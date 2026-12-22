{
  modules.nixos.base = {
    environment.localBinInPath = true;

    programs.bash.promptInit = ''
        PS1='\w λ '
      '';
    };

    programs.nano.enable = false;
  };
}
