{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.nix-settings = {
    pkgs,
    lib,
    ...
  }: {
    documentation.nixos.enable = false;

    security.sudo.extraConfig = ''
      Defaults pwfeedback
    '';

    programs = {
      appimage = {
        enable = true;
        binfmt = true;
      };
      nix-ld.enable = true;
      nh = {
        enable = true;
        flake = "$HOME/nix";
        clean = {
          enable = true;
          extraArgs = "--keep-since 7d --keep 5";
        };
      };
    };

    nix = {
      channel.enable = false;
      optimise.automatic = true;
      settings.experimental-features = ["nix-command" "flakes"];
    };

    nixpkgs.config.allowUnfree = true;
  };

  # Extra arguments every perSystem block (and moduleWithSystem) can take
  perSystem = {...}: {
    _module.args = {
      # Where matugen writes the generated theme files at runtime
      themeDir = "/home/mao/.local/state/theme";
    };
  };
}
