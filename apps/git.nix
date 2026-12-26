{ pkgs, inputs, ... }:
inputs.wrapper-modules.wrappers.git.wrap {
  inherit pkgs;
  package = pkgs.gitFull;
  settings.credential.helper = "${pkgs.gitFull}/bin/git-credential-libsecret";
}
