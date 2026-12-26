{ pkgs, wrap, ... }:
wrap {
  package = pkgs.nh;
  runShell = [ ''export NH_FLAKE="''${NH_FLAKE:-$HOME/nix}"'' ];
}
