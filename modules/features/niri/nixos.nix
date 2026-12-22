{
  modules.nixos.desktop = { pkgs, ... }: {
    programs.niri = {
      enable = true;
      package = pkgs.mao.niri;
      useNautilus = false;
    };

    # niri-flake's binary cache for niri-unstable on x86_64 (see niri.nix)
    nix.settings = {
      extra-substituters = [ "https://niri-epireyn.cachix.org" ];
      extra-trusted-public-keys = [
        "niri-epireyn.cachix.org-1:tlVyFN7CtsDT+ZcLPS+ekFWeT1X6X4OqvWqbBMyIzFA="
      ];
    };

    environment.systemPackages = [
      pkgs.xwayland-satellite
    ];
  };
}
