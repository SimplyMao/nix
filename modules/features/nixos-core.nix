{ inputs, ... }: {
  modules.nixos.base = {
    imports = [ inputs.nixos-core.nixosModules.default ];
    system.nixos-core.enable = true;
  };
}
