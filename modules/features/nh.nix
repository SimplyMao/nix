{
  wrappers.nh =
    { wlib, pkgs, ... }:
    {
      imports = [ wlib.modules.default ];
      package = pkgs.nh;
      # an NH_FLAKE already in the environment wins, so `NH_FLAKE=~/other nh os switch` works
      runShell = [ ''export NH_FLAKE="''${NH_FLAKE:-$HOME/nix}"'' ];
    };
}
