{ ... }: {
  flake.nixosModules.networking = { ... }: {
    networking = {
      hostName = "nixos";
      firewall.enable = false;
      networkmanager = {
        enable = true;
        dns = "none";
      };
      nameservers = [
        "1.1.1.1"
        "1.0.0.1"
      ];
    };
    systemd.services.NetworkManager-wait-online.enable = false;
  };
}
