machine:
let
  inputs = import ../.tack { };
  inherit (inputs.nixpkgs) lib;
  apps = import ../apps;
  theme = import ../theme lib;

  files = lib.filter (lib.hasSuffix ".nix") (map toString (lib.filesystem.listFilesRecursive ./.));

  my = lib.mapAttrs (
    name: same:
    if lib.length same == 1 then
      lib.head same
    else
      throw "my.${name} could be ${lib.concatStringsSep " or " same}"
  ) (lib.groupBy (file: lib.removeSuffix ".nix" (baseNameOf file)) files);
in
lib.nixosSystem {
  specialArgs = {
    inherit
      my
      inputs
      apps
      theme
      ;
  };
  modules = [ machine ];
}
