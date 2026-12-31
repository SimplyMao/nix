{ pkgs, inputs, ... }:
let
  user = {
    name = "SimplyMao";
    email = "maoirymden@proton.me";
  };
in
inputs.wrapper-modules.wrappers.git.wrap {
  inherit pkgs;
  package = pkgs.gitFull;
  settings = {
    inherit user;
    credential.helper = "${pkgs.gitFull}/bin/git-credential-libsecret";
    url."git@github.com:simplymao/".insteadOf = "https://github.com/simplymao/";
  };
  passthru = { inherit user; };
}
