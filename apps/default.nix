let
  inputs = import ../.tack { };
  inherit (inputs.nixpkgs) lib;

  pkgs = import inputs.nixpkgs {
    system = "x86_64-linux";
    config.allowUnfree = true;
  };

  wrap = app: inputs.wrapper-modules.lib.wrapPackage ({ inherit pkgs; } // app);

  build =
    file:
    let
      name = lib.removeSuffix ".nix" file;
    in
    lib.nameValuePair name (
      import (./. + "/${file}") {
        inherit
          lib
          pkgs
          inputs
          apps
          wrap
          ;
        theme = import ../theme lib;
      }
    );

  apps = lib.mapAttrs' (file: _: build file) (removeAttrs (builtins.readDir ./.) [ "default.nix" ]);
in
apps
