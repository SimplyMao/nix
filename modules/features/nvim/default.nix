{
  moduleWithSystem,
  inputs,
  ...
}: {
  flake.nixosModules.nvim = moduleWithSystem ({self', ...}: {config, ...}: let
    c = config.colors;
    colorsLua = "${config.themeDir}/nvim.lua";
  in {
    environment.systemPackages = with self'.packages; [
      nvim
    ];

    # Config lives next to this file and is edited in place
    systemd.user.tmpfiles.rules = [
      "L %h/.config/nvim - - - - %h/nix/modules/features/nvim"
    ];

    matugen.templates."nvim.lua" = {
      text = ''
        require("mini.base16").setup({
          palette = {
            base00 = "#${c.surface}",
            base01 = "#${c.surface_container}",
            base02 = "#${c.surface_container_highest}",
            base03 = "#${c.outline}",
            base04 = "#${c.on_surface_variant}",
            base05 = "#${c.on_surface}",
            base06 = "#${c.secondary_fixed}",
            base07 = "#${c.primary_fixed}",
            base08 = "#${c.red}",
            base09 = "#${c.yellow}",
            base0A = "#${c.tertiary}",
            base0B = "#${c.green}",
            base0C = "#${c.cyan}",
            base0D = "#${c.primary}",
            base0E = "#${c.magenta}",
            base0F = "#${c.secondary}",
          },
        })
      '';
      reload = ''
        for sock in "$XDG_RUNTIME_DIR"/nvim.*; do
          nvim --server "$sock" --remote-send '<Cmd>lua dofile("${colorsLua}")<CR>' || true
        done
      '';
    };
  });

  perSystem = {pkgs, ...}: {
    # Neovim with LSPs and the treesitter toolchain on its PATH
    packages.nvim = inputs.wrapped.wrappers.neovim.wrap {
      inherit pkgs;

      settings.aliases = [
        "vi"
      ];

      hosts.python3.nvim-host.enable = false;
      hosts.node.nvim-host.enable = false;
      hosts.ruby.nvim-host.enable = false;

      runtimePkgs = with pkgs; [
        nil
        lua-language-server
        tree-sitter
        gcc
      ];
    };
  };
}
