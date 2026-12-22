{
  modules.nixos.desktop = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.mao.voxtype ];
  };
}
