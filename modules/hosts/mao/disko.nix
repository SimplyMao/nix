{inputs, ...}: {
  # The disk layout for impermanence: / in RAM, everything kept lives on btrfs
  # subvolumes (/nix and /persist). Only used once `persistence.enable` is on;
  # until then the partitions in _hardware.nix are what's mounted.
  #
  # Applying this FORMATS THE DISK. It's run once, from the installer.
  hosts.mao = {config, ...}: {
    imports = [inputs.disko.nixosModules.disko];

    disko.enableConfig = config.persistence.enable;

    disko.devices = {
      disk.main = {
        # Set before installing: `ls -l /dev/disk/by-id/` on this machine
        device = "/dev/disk/by-id/CHANGE-ME";
        type = "disk";
        content = {
          type = "gpt";
          partitions = {
            esp = {
              name = "ESP";
              size = "1G";
              type = "EF00";
              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                mountOptions = ["fmask=0077" "dmask=0077"];
              };
            };
            root = {
              name = "root";
              size = "100%";
              content = {
                type = "btrfs";
                extraArgs = ["-f"];
                subvolumes = {
                  "/persist" = {
                    mountpoint = "/persist";
                    mountOptions = ["subvol=persist" "noatime" "compress=zstd:1"];
                  };
                  "/nix" = {
                    mountpoint = "/nix";
                    mountOptions = ["subvol=nix" "noatime" "compress=zstd:1"];
                  };
                };
              };
            };
          };
        };
      };

      nodev."/" = {
        fsType = "tmpfs";
        mountOptions = ["size=25%" "mode=755"];
      };
    };
  };
}
