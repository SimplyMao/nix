{ self, ... }: {
  flake.nixosModules.features =
    { ... }:
    let
      modules = with self.nixosModules; [
        packages
        colors
        theme
        niri
        foot
        neovim
        quickshell
        mako
        keyd
        bash
        gtk
        git
      ];
    in
    {
      imports = modules;
    };
}
