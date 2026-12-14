{ inputs, ... }:
{
  nixpkgsOverlays = [ inputs.cachyos.overlays.pinned ];

  modules.nixos.eac =
    { pkgs, ... }:
    {
      imports = [
        inputs.cachyos.nixosModules.cachyos-eac
        inputs.cachyos.nixosModules.epic-eac
      ];

      cachyos-eac.enable = true;
      services.epic-eac.enable = true;

      nix.settings = {
        extra-substituters = [ "https://cache.lantian.pub/lantian" ];
        extra-trusted-public-keys = [
          "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
        ];
      };

      environment.systemPackages = [ pkgs.sbctl ];

      # CachyOS EAC CA, to enroll into Secure Boot's db once by hand (see README).
      environment.etc."cachyos-eac".source = pkgs.cachyosKernels.cachyos-eac-signing-key;

      # Where `sbctl enroll-keys --custom` picks up extra db certs (the Arch
      # package installs it here). Without it the CA never reaches db and the
      # firmware rejects the CachyOS-signed systemd-boot.
      systemd.tmpfiles.rules = [
        "d /var/lib/sbctl/keys/custom/db 0755 root root -"
        "C+ /var/lib/sbctl/keys/custom/db/cachyos-eac-ca.der 0644 root root - ${pkgs.cachyosKernels.cachyos-eac-signing-key}/cachyos-eac-ca.der"
      ];
    };
}
