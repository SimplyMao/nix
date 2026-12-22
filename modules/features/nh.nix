{
  modules.nixos.base = {
    programs.nh = {
      enable = true;
      flake = "$HOME/nix";
    };
  };
}
