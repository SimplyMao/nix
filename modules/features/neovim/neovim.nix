{
  # Neovim with LSPs and the treesitter toolchain on its PATH
  wrappers.neovim = {
    wlib,
    pkgs,
    ...
  }: {
    imports = [wlib.wrapperModules.neovim];

    settings.aliases = ["vi"];

    hosts.python3.nvim-host.enable = false;
    hosts.node.nvim-host.enable = false;
    hosts.ruby.nvim-host.enable = false;

    runtimePkgs = with pkgs; [
      git # vim.pack clones plugins with it
      nil
      lua-language-server
      tree-sitter
      gcc
    ];
  };
}
