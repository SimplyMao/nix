{self, ...}: {
  # Collection of everything that makes up the look of the system
  flake.nixosModules.theme = {...}: let
    modules = with self.nixosModules; [
      colors
      fonts
      gtk
    ];
  in {
    imports = modules;
  };
}
