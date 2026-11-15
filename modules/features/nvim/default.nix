{
  moduleWithSystem,
  inputs,
  ...
}: {
  flake.nixosModules.nvim = moduleWithSystem ({self', ...}: {...}: {
    environment.systemPackages = with self'.packages; [
      nvim
    ];

    # Config lives next to this file and is edited in place
    systemd.user.tmpfiles.rules = [
      "L %h/.config/nvim - - - - %h/nix/modules/features/nvim"
    ];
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
