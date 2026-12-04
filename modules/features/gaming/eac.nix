{ inputs, ... }:
{
  nixpkgsOverlays = [ inputs.chaotic.overlays.default ];

  modules.nixos.eac =
    { lib, pkgs, ... }:
    {
      imports = [ inputs.chaotic.nixosModules.cachyos-eac ];

      chaotic.cachyos-eac.enable = true;

      specialisation.eac.configuration.boot.kernelPackages = lib.mkForce (
        pkgs.linuxPackages_cachyos-eac-bin.extend (
          _: super: {
            kernel = super.kernel.overrideAttrs (old: {
              nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.kmod ];
              postInstall = (old.postInstall or "") + ''
                depmod -b "$out" -a ${super.kernel.modDirVersion}
              '';
            });
          }
        )
      );

      environment.systemPackages = [
        pkgs.sbctl
        pkgs.linux_cachyos-eac-bin.enroll
      ];
    };
}
