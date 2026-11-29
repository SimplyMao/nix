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
      imports = [ wrapperModules._dynamic ];

      options = {
        initLua = lib.mkOption {
          type = wlib.types.stringable;
          default = lib.fileset.toSource {
            root = ./.;
            fileset = lib.fileset.difference ./. (lib.fileset.fileFilter (f: f.hasExt "nix") ./.);
          };
        };
        dynamicInitLua = lib.mkOption {
          type = lib.types.either wlib.types.stringable lib.types.luaInline;
          default = lib.generators.mkLuaInline ''
            (function()
              local directory = (vim.env.NIXCONF_ROOT or (vim.uv.os_homedir() .. '/nix')) .. '/modules/features/neovim'
              if vim.fn.filereadable(directory .. '/lua/init.lua') == 1 then
                return directory
              end
              return ${lib.generators.toLua { } (toString config.initLua)}
            end)()
          '';
        };
      };

      config = {
        settings.aliases = [ "vi" ];
        settings.config_directory =
          if config.dynamicMode then config.dynamicInitLua else toString config.initLua;

        hosts.python3.nvim-host.enable = false;
        hosts.node.nvim-host.enable = false;
        hosts.ruby.nvim-host.enable = false;

        runtimePkgs = [
          pkgs.git
          pkgs.ripgrep
          pkgs.fd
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
            pkgs.vimPlugins.nvim-web-devicons
            pkgs.vimPlugins.alpha-nvim

            pkgs.vimPlugins.lspkind-nvim
            pkgs.vimPlugins.colorful-menu-nvim
            pkgs.vimPlugins.blink-cmp
          ];
        };

        specs.lazyPlugins = {
          lazy = true;
          data = [
            pkgs.vimPlugins.nvim-autopairs
            pkgs.vimPlugins.flash-nvim
            pkgs.vimPlugins.fff-nvim
            pkgs.vimPlugins.mini-files
          ];
        };
      };
    };

  wrappers.neovim = { wlib, ... }: {
    imports = [
      wlib.wrapperModules.neovim
      wrapperModules._neovim-main
      wrapperModules._neovim-lua
      wrapperModules._neovim-nix
    ];
  };

  wrappers.neovimDynamic = { wlib, ... }: {
    imports = [
      wlib.wrapperModules.neovim
      wrapperModules._neovim-main
      wrapperModules._neovim-allServers
    ];
    dynamicMode = true;
  };
}
