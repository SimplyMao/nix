{
  modules.nixos.base = {
    programs.nh = {
      enable = true;
      flake = "$HOME/nix";
      clean = {
        enable = true;
        extraArgs = "--keep-since 7d --keep 5";
      };
    };
  };
}
