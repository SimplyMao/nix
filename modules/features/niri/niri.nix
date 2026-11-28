{inputs, ...}: {
  wrappers.niri = {
    wlib,
    lib,
    pkgs,
    ...
  }: {
    imports = [wlib.wrapperModules.niri];

    package = inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.niri;
    "config.kdl".content = builtins.replaceStrings ["@lf@"] [(lib.getExe pkgs.mao.lf)] (
      builtins.readFile ./config.kdl
    );
  };
}
