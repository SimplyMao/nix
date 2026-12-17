{
  modules.nixos.desktop = { pkgs, ... }: {
    programs.niri = {
      enable = true;
      package = pkgs.mao.niri;
      useNautilus = false;
    };

    environment.systemPackages = [
      pkgs.xwayland-satellite
    ];
  };
}
