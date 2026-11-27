{
  modules.nixos.desktop = {
    # Caps lock: esc on tap, super on hold
    services.keyd = {
      enable = true;
      keyboards.default = {
        ids = ["*"];
        settings.main.capslock = "overload(meta, esc)";
      };
    };
  };
}
