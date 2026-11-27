{inputs, ...}: {
  # Wipes / on every boot; only what's listed under `persistence.*` survives.
  # Off until a host sets `persistence.enable = true` (needs the disko layout).
  modules.nixos.base = {
    lib,
    config,
    ...
  }: let
    cfg = config.persistence;
  in {
    imports = [
      inputs.impermanence.nixosModules.impermanence
    ];

    config = lib.mkIf cfg.enable {
      fileSystems."/persist".neededForBoot = true;

      programs.fuse.userAllowOther = true;

      boot.tmp.cleanOnBoot = lib.mkDefault true;

      environment.persistence = {
        "/persist/userdata".users."${cfg.user}" = {
          directories = cfg.data.directories;
          files = cfg.data.files;
        };

        "/persist/usercache".users."${cfg.user}" = {
          directories = cfg.cache.directories;
          files = cfg.cache.files;
        };

        "/persist/system" = {
          hideMounts = true;
          directories =
            [
              "/var/log"
              "/var/lib/nixos"
              "/var/lib/systemd/coredump"
              "/var/lib/systemd/timers"
              "/etc/NetworkManager/system-connections"
            ]
            ++ cfg.directories;
          files = ["/etc/machine-id"] ++ cfg.files;
        };
      };
    };
  };
}
