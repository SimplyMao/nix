{ ... }: {
  flake.nixosModules.theme = { pkgs, ... }: {
    fonts = {
      packages = with pkgs; [
        nerd-fonts.jetbrains-mono
        inter
        lora
      ];
      fontconfig = {
        enable = true;
        defaultFonts = {
          monospace = [ "JetBrainsMono Nerd Font Mono" ];
          sansSerif = [ "Inter" ];
          serif = [ "Lora" ];
        };
        antialias = true;
        hinting.enable = false;
        subpixel = {
          rgba = "none";
          lcdfilter = "none";
        };
      };
    };
  };
}
