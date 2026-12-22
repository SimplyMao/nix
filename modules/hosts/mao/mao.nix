{ self, ... }: {
  hosts.mao = {
    imports = [
      self.modules.nixos.base
      self.modules.nixos.desktop

      self.modules.nixos.gaming
      self.modules.nixos.eac

      ./_hardware.nix
    ];

    networking.hostName = "mao";

    programs.appimage = {
      enable = true;
      binfmt = true;
    };

    system.stateVersion = "26.05";
  };
}
