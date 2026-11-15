{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.nixos = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      desktop
      maoConfiguration
      amdDrivers
      git
      nvim
      claude-code
      gaming
    ];
  };
}
