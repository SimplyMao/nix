{self, ...}: {
  hosts.mao = {
    imports = [
      self.modules.nixos.base
      self.modules.nixos.desktop

      self.modules.nixos.gaming

      ./_hardware.nix
    ];

    # Impermanence + the disko layout. Only turn on as part of a reinstall
    # (see README); on the current install this would leave nothing to boot.
    persistence.enable = false;

    networking.hostName = "mao";

    system.stateVersion = "26.05";
  };
}
