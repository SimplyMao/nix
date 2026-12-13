{
  modules.nixos.desktop = { pkgs, ... }: {
    programs.niri = {
      enable = true;
      package = pkgs.mao.niri;
    };

    environment.systemPackages = [
      pkgs.xwayland-satellite
      pkgs.gnome-control-center
    ];
  };
}
