{ lib, apps, ... }:
{
  environment.systemPackages = [ apps.voxtype ];

  # Control_R starts and stops a recording (binds in niri.nix)
  systemd.user.services.voxtype = {
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    enableDefaultPath = false;
    serviceConfig = {
      ExecStart = "${lib.getExe apps.voxtype} daemon";
      Restart = "on-failure";
      RestartSec = 2;
    };
  };
}
