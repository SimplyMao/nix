{
  # Bar config is the QML files next to this one
  wrappers.quickshell = {wlib, ...}: {
    imports = [wlib.wrapperModules.quickshell];

    configDir = ./.;
    wrapperVariants.qs = {};
  };
}
