{
  modules.nixos.base = {
    environment.localBinInPath = true;

    programs.bash = {
      enable = true;
      promptInit = ''
        PS1='\w λ '
      '';
      interactiveShellInit = ''
        # lf: cd into the last directory on quit
        lf() {
          cd "$(command lf -print-last-dir "$@")" || return
        }
      '';
    };

    programs.nano.enable = false;
  };
}
