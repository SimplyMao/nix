{
  # On the environment shell's PATH (environment.nix); jj uses it for clone/fetch/push.
  wrappers.git =
    { wlib, pkgs, ... }:
    {
      imports = [ wlib.wrapperModules.git ];
      # gitFull ships git-credential-libsecret and is in the binary cache
      package = pkgs.gitFull;
      # https logins go through the Secret Service (oo7, see keyring.nix)
      settings.credential.helper = "${pkgs.gitFull}/bin/git-credential-libsecret";
    };
}
