{inputs, ...}: {
  # The disk layout: an ESP and one btrfs partition with subvolumes for / and /nix.
  # NixOS mounts these from here (_hardware.nix has no fileSystems).
  #
  # Running the disko CLI on this FORMATS THE DISK. It's only for fresh installs.
  hosts.mao = {
    imports = [inputs.disko.nixosModules.disko];

    disko.devices = {
      disk.main = {
        # `ls -l /dev/disk/by-id/` on this machine (Corsair Force MP510)
        device = "/dev/disk/by-id/nvme-Force_MP510_204382990001291945A8";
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
                  "/root" = {
                    mountpoint = "/";
                    mountOptions = ["subvol=root" "noatime" "compress=zstd:1"];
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
    };
  };
}
