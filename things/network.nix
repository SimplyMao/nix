{
  networking = {
    networkmanager = {
      enable = true;
      dns = "none";
    };
    nameservers = [
      "1.1.1.1"
      "1.0.0.1"
    ];
    firewall.enable = false;
  };
  systemd.services.NetworkManager-wait-online.enable = false;

  programs.ssh.extraConfig = ''
    Host github.com
      IdentitiesOnly yes
      IdentityFile ~/.ssh/id_ed25519
  '';
}
