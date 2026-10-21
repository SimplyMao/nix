{ ... }: {
  flake.nixosModules.gtk =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      c = config.colors;

      css = lib.concatStrings (
        lib.mapAttrsToList (name: color: "@define-color ${name} #${color};\n") {
          accent_color = c.primary;
          accent_bg_color = c.primary;
          accent_fg_color = c.on_primary;
          destructive_color = c.error;
          destructive_bg_color = c.error_container;
          destructive_fg_color = c.on_error_container;
          window_bg_color = c.surface;
          window_fg_color = c.on_surface;
          view_bg_color = c.surface_container_low;
          view_fg_color = c.on_surface;
          headerbar_bg_color = c.surface_container;
          headerbar_fg_color = c.on_surface;
          headerbar_backdrop_color = c.surface;
          sidebar_bg_color = c.surface_container_low;
          sidebar_fg_color = c.on_surface;
          sidebar_backdrop_color = c.surface;
          card_bg_color = c.surface_container;
          card_fg_color = c.on_surface;
          popover_bg_color = c.surface_container_high;
          popover_fg_color = c.on_surface;
          dialog_bg_color = c.surface_container_high;
          dialog_fg_color = c.on_surface;
        }
      );

      gtkCss = pkgs.writeText "gtk.css" ''
        @import url("file://${config.themeDir}/gtk.css");
      '';
    in
    {
      environment.systemPackages = [ pkgs.adw-gtk3 ];

      programs.dconf.profiles.user.databases = [
        {
          settings."org/gnome/desktop/interface" = {
            gtk-theme = "adw-gtk3-dark";
            color-scheme = "prefer-dark";
          };
        }
      ];

      systemd.user.tmpfiles.rules = [
        "L+ %h/.config/gtk-3.0/gtk.css - - - - ${gtkCss}"
        "L+ %h/.config/gtk-4.0/gtk.css - - - - ${gtkCss}"
      ];

      matugen.templates."gtk.css" = {
        text = css;
        reload = ''
          dconf write /org/gnome/desktop/interface/gtk-theme "'adw-gtk3'"
          dconf reset /org/gnome/desktop/interface/gtk-theme
        '';
      };
    };
}
