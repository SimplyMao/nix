{ self, ... }: {
  hosts.mao = {
    imports = [
      self.modules.nixos.base
      self.modules.nixos.desktop

      self.modules.nixos.gaming

      ./_hardware.nix
    ];

    networking.hostName = "mao";

    system.stateVersion = "26.05";
  };
}
