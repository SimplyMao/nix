{ apps, ... }:
{
  # the daemon and its Control_R bind are in niri/config.kdl
  environment.systemPackages = [ apps.voxtype ];
}
