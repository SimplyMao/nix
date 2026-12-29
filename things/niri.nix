{
  lib,
  pkgs,
  apps,
  ...
}:
let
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
  environment.etc."niri/config.kdl".source = checked;

  nix.settings = {
    extra-substituters = [ "https://niri-epireyn.cachix.org" ];
    extra-trusted-public-keys = [
      "niri-epireyn.cachix.org-1:tlVyFN7CtsDT+ZcLPS+ekFWeT1X6X4OqvWqbBMyIzFA="
    ];
  };
}
