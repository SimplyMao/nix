{
  # Built as `pkgs.mao.mako` but not installed: quickshell is the notification
  # server. Add it to modules.nixos.desktop if you switch back to mako.
  wrappers.mako = {wlib, ...}: {
    imports = [wlib.wrapperModules.mako];
  };
}
