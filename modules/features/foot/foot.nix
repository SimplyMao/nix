{
  wrappers.foot = { wlib, ... }: {
    imports = [ wlib.wrapperModules.foot ];

    settings = {
      main = {
        font = "JetBrainsMono Nerd Font Mono:size=17";
        pad = "10x10";
      };
      colors-dark = {
        alpha = "0.85";
        alpha-mode = "all";
        blur = true;
      };
    };
  };
}
