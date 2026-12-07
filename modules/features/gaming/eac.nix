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
    };
}
