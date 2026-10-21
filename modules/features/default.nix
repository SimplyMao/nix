{ self, ... }: {
  flake.nixosModules.features =
    { ... }:
    let
      modules = with self.nixosModules; [
        packages
        fuzzel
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
