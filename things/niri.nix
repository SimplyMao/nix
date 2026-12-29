{
  lib,
  pkgs,
  apps,
  ...
}:
let
  # a broken config fails the build instead of the session
  checked = pkgs.runCommand "config.kdl" { } ''
    HOME=$TMPDIR ${lib.getExe apps.niri} validate -c ${./niri/config.kdl}
    cp ${./niri/config.kdl} $out
  '';
in
{
  programs.niri = {
    enable = true;
    package = apps.niri;
    useNautilus = false;
  };
  # niri watches this path and reloads by itself when a switch changes it
  environment.etc."niri/config.kdl".source = checked;

  # niri-flake's binary cache for niri-unstable on x86_64 (see apps/niri.nix)
  nix.settings = {
    extra-substituters = [ "https://niri-epireyn.cachix.org" ];
    extra-trusted-public-keys = [
      "niri-epireyn.cachix.org-1:tlVyFN7CtsDT+ZcLPS+ekFWeT1X6X4OqvWqbBMyIzFA="
    ];
  };

  environment.systemPackages = [ pkgs.xwayland-satellite ];
}
