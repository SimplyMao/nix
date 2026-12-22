{
  modules.nixos.desktop = { pkgs, ... }: {
    fonts = {
      packages = with pkgs; [
        nerd-fonts.jetbrains-mono
        inter
        lora
      ];
      fontconfig = {
        defaultFonts = {
          monospace = [ "JetBrainsMono Nerd Font Mono" ];
          sansSerif = [ "Inter" ];
          serif = [ "Lora" ];
        };
        hinting.enable = false;
        subpixel.lcdfilter = "none";
      };
    };
  };
}
