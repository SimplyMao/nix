{
  programs.bash.promptInit = ''
    PS1='\w λ '
  '';
  programs.nano.enable = false;

  environment.localBinInPath = true;
}
