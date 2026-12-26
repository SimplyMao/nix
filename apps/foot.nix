{
  lib,
  pkgs,
  theme,
  inputs,
  ...
}:
let
  hex = lib.removePrefix "#";
  colors =
    prefix: list:
    lib.listToAttrs (lib.imap0 (n: color: lib.nameValuePair "${prefix}${toString n}" (hex color)) list);
in
inputs.wrapper-modules.wrappers.foot.wrap {
  inherit pkgs;
  settings = {
    main = {
      font = "${theme.mono}:size=17";
      pad = "10x10";
    };
    colors-dark = {
      alpha = "0.85";
      alpha-mode = "all";
      blur = true;

      background = hex theme.base00;
      foreground = hex theme.base07;
      selection-foreground = hex theme.base02;
      selection-background = hex theme.base01;
    }
    // colors "regular" theme.normal
    // colors "bright" theme.bright;
  };
}
