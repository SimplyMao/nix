{
  modules.nixos.desktop = {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
    };
  };
}
