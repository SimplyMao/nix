{ wrapperModules, ... }: {
  wrappers._neovim-main =
    {
      config,
      wlib,
      lib,
      pkgs,
      ...
    }:
    {
      options = {
        initLua = lib.mkOption {
          type = wlib.types.stringable;
          default = lib.fileset.toSource {
            root = ./.;
            fileset = lib.fileset.difference ./. (lib.fileset.fileFilter (f: f.hasExt "nix") ./.);
          };
        };
      };

      config = {
        settings.aliases = [ "vi" ];
        settings.config_directory = toString config.initLua;

        hosts.python3.nvim-host.enable = false;
        hosts.node.nvim-host.enable = false;
        hosts.ruby.nvim-host.enable = false;

        runtimePkgs = [
          pkgs.git
          pkgs.ripgrep
          pkgs.fd
          pkgs.fzf
        ];

        specs.init = {
          before = [ "MAIN_INIT" ];
          config = "require('init')";
          data = null;
        };

        specs.plugins = {
          after = [ "init" ];
          before = [ "MAIN_INIT" ];
          data = [
            pkgs.vimPlugins.lz-n
            pkgs.vimPlugins.nvim-lspconfig
            pkgs.vimPlugins.nvim-treesitter.withAllGrammars
            pkgs.vimPlugins.mini-icons
            pkgs.vimPlugins.alpha-nvim

            pkgs.vimPlugins.colorful-menu-nvim
            pkgs.vimPlugins.blink-cmp
          ];
        };

        specs.lazyPlugins = {
          lazy = true;
          data = [
            pkgs.vimPlugins.blink-pairs
            pkgs.vimPlugins.flash-nvim
            pkgs.vimPlugins.fzf-lua
            pkgs.vimPlugins.mini-files
          ];
        };
      };
    };

  wrappers.neovim = { wlib, ... }: {
    imports = [
      wlib.wrapperModules.neovim
      wrapperModules._neovim-main
      wrapperModules._neovim-allServers
    ];
  };
}
