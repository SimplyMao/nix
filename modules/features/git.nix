{
  modules.nixos.desktop =
    { config, pkgs, ... }:
    {
      # Credentials go through the Secret Service (oo7, see keyring.nix)
      programs.git = {
        enable = true;
        package = pkgs.gitFull;
        config.credential.helper = "${config.programs.git.package}/bin/git-credential-libsecret";
      };
    };
}
