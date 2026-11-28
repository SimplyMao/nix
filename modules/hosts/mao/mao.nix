{self, ...}: {
  hosts.mao = {
    imports = [
      self.modules.nixos.base
      self.modules.nixos.desktop

      self.modules.nixos.gaming

      ./_hardware.nix
    ];

    # Impermanence + the disko layout. Install with the README's reinstall
    # steps; switching to this on the old single-btrfs install won't boot.
    persistence.enable = true;

    networking.hostName = "mao";

    system.stateVersion = "26.05";
  };
}
