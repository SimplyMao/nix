{
  modules.nixos.desktop = {
    services.displayManager.ly = {
      enable = true;
      x11Support = false;
      settings = {
        hide_version_string = true;
        hide_key_hints = true;
        bigclock = "en";
        bigclock_12hr = false;
        session_log = "null";
      };
    };
  };
}
