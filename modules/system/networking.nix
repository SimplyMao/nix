{ ... }: {
  flake.nixosModules.networking = { ... }: {
    networking = {
      hostName = "nixos";
      networkmanager = {
        enable = true;
        dns = "none";
      };
      nameservers = [
        "1.1.1.1"
        "8.8.8.8"
      ];
    };
    systemd.services.NetworkManager-wait-online.enable = false;
  };
}
