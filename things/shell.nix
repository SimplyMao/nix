{ lib, pkgs, ... }:
let
  # started with the niri session, restarted if it crashes
  session = command: {
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    enableDefaultPath = false;
    startLimitIntervalSec = 0;
    serviceConfig = {
      ExecStart = command;
      Restart = "on-failure";
      RestartSec = 2;
    };
  };
in
{
  environment.systemPackages = [ pkgs.quickshell ];
  security.pam.services.quickshell = { };

  systemd.user.services.quickshell =
    lib.recursiveUpdate (session (lib.getExe' pkgs.quickshell "qs"))
      {
        serviceConfig.KillMode = "process";
      };
  systemd.user.services.swaybg = session "${lib.getExe pkgs.swaybg} -i %h/nix/walls/wave.png";
}
