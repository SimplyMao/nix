{
  modules.nixos.desktop = {
    persistence.cache.directories = [
      ".local/state/wireplumber"
    ];

    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };
  };
}
