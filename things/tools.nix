{ pkgs, apps, ... }:
{
  environment.systemPackages =
    (with apps; [
      git
      jj
      jjui
      nh
    ])
    ++ (with pkgs; [
      claude-code
      swaybg
      aria2
      nitch
      tack
    ]);
}
