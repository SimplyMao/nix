{self, ...}: {
  # Everything that makes up the look of the system
  flake.nixosModules.systemTheme = {...}: let
    modules = with self.nixosModules; [
      bibataCursors
      catppuccinGtk
      catppuccinPlymouth
    ];
  in {
    imports = modules;
  };
}
