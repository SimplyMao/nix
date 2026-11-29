{
  modules.nixos.desktop = { pkgs, ... }: {
    programs.foot = {
      enable = true;
      package = pkgs.mao.foot;
    };

    xdg.terminal-exec = {
      enable = true;
      settings.default = [ "foot.desktop" ];
    };
  };
}
