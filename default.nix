{
  apps = import ./apps;

  machines = builtins.mapAttrs (_: import ./things) {
    mao = ./fleet/mao.nix;
  };
}
