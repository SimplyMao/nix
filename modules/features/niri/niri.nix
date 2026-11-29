{ inputs, ... }: {
  wrappers.niri =
    {
      wlib,
      pkgs,
      ...
    }:
    {
      imports = [ wlib.wrapperModules.niri ];

      package = inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.niri;
      "config.kdl".content = builtins.readFile ./config.kdl;
    };
}
