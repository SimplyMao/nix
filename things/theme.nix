{
  lib,
  pkgs,
  theme,
  ...
}:
{
  console.colors = map (lib.removePrefix "#") (theme.normal ++ theme.bright);

  fonts.packages = [
    pkgs.nerd-fonts.jetbrains-mono
    pkgs.inter
    pkgs.lora
  ];
  fonts.fontconfig = {
    defaultFonts = {
      serif = [ theme.serif ];
      sansSerif = [ theme.sans ];
      monospace = [ theme.mono ];
    };
    hinting.enable = false;
    subpixel.lcdfilter = "none";
  };
}
