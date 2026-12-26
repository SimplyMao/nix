{
  pkgs,
  apps,
  inputs,
  ...
}:
(inputs.nvf.lib.neovimConfiguration {
  inherit pkgs;
  modules = [
    (
      { lib, ... }:
      let
        inherit (lib.generators) mkLuaInline;
        inherit (lib.nvim.dag) entryAfter;

        bind = mode: key: action: {
          inherit mode key action;
          silent = true;
        };
        bindExpr = mode: key: action: {
          inherit mode key;
          action = mkLuaInline action;
          expr = true;
          silent = false;
        };
      in
      {
        vim = {
          viAlias = true;
          vimAlias = false;
          vendoredKeymaps.enable = false;
          preventJunkFiles = false;
          undoFile.enable = true;
          globals.mapleader = " ";
          # nvf sets "," otherwise; neovim's own default
          globals.maplocalleader = "\\";

          # opts.lua
          options = {
            number = true;
            relativenumber = true;
            confirm = true;
            cmdheight = 0;
            clipboard = "unnamedplus";
            ignorecase = true;
            smartcase = true;
            incsearch = true;
            wrap = false;
            tabstop = 4;
            shiftwidth = 4;
            expandtab = true;
            scrolloff = 9;
            cursorline = true;
            signcolumn = "yes";
            laststatus = 3;
            splitbelow = true;
            splitright = true;
            winborder = "single";
            pumheight = 16;
            updatetime = 300;
            termguicolors = true;
            mouse = "a";

            # nvf sets these differently otherwise; neovim's own defaults
            cursorlineopt = "both";
            tm = 1000;

            # completion.lua: built-in completion, no plugin
            autocomplete = true;
            complete = "o,.^5,w^5,b^5";
            completeopt = "menuone,noselect,popup,fuzzy";
            wildmode = "noselect:lastused,full";
            wildoptions = "pum,fuzzy";
          };

          # keymap.lua + completion.lua
          keymaps = [
            ((bind "n" "<leader>tn" "<cmd>tabnew<cr>") // { desc = "New Tab"; })
            ((bind "n" "<leader>tc" "<cmd>tabclose<cr>") // { desc = "Close Tab"; })
            ((bind "n" "<S-h>" "<cmd>tabprev<cr>") // { desc = "Prev Tab"; })
            ((bind "n" "<S-l>" "<cmd>tabnext<cr>") // { desc = "Next Tab"; })

            (bind "n" "<M-h>" "<C-w>h")
            (bind "n" "<M-j>" "<C-w>j")
            (bind "n" "<M-k>" "<C-w>k")
            (bind "n" "<M-l>" "<C-w>l")
            (bind "n" "<A-w>" "<C-w><C-w>")

            (bind "i" "<M-h>" "<Left>")
            (bind "i" "<M-l>" "<Right>")

            (bind "v" "J" ":m '>+1<CR>gv=gv")
            (bind "v" "K" ":m '<-2<CR>gv=gv")

            (bind "n" "z{" "zfi{")
            (bind "n" "z(" "zfi(")
            (bind "n" "<leader><esc>" "<cmd>:noh<return>")

            (
              (bind "n" "<leader>e" "<cmd>lua MiniFiles.open(vim.api.nvim_buf_get_name(0), false)<cr>")
              // {
                desc = "Open mini.files at current file";
              }
            )

            (
              (bindExpr "i" "<Tab>" ''
                function()
                  if vim.fn.pumvisible() == 1 then
                    return vim.fn.complete_info({ "selected" }).selected == -1 and "<C-n><C-y>" or "<C-y>"
                  elseif vim.snippet.active({ direction = 1 }) then
                    return "<cmd>lua vim.snippet.jump(1)<cr>"
                  end
                  return "<Tab>"
                end
              '')
              // {
                desc = "Accept completion / next snippet field";
              }
            )
            (bindExpr "c" "<Up>" ''
              function()
                return vim.fn.wildmenumode() == 1 and "<C-e><Up>" or "<Up>"
              end
            '')
            (bindExpr "c" "<Down>" ''
              function()
                return vim.fn.wildmenumode() == 1 and "<C-e><Down>" or "<Down>"
              end
            '')
          ];

          augroups = [
            { name = "mao_cmdline_complete"; }
            { name = "mao_lsp"; }
          ];
          autocmds = [
            {
              event = [ "CmdlineChanged" ];
              pattern = [
                ":"
                "/"
                "?"
              ];
              group = "mao_cmdline_complete";
              callback = mkLuaInline ''
                function()
                  vim.fn.wildtrigger()
                end
              '';
            }
            # nvim-lspconfig.lua
            {
              event = [ "LspAttach" ];
              group = "mao_lsp";
              callback = mkLuaInline ''
                function(args)
                  local opts = { noremap = true, silent = true, buffer = args.buf }

                  vim.keymap.set("v", "F", vim.lsp.buf.format, opts)
                  vim.keymap.set("n", "<leader>F", vim.lsp.buf.format, opts)
                  vim.keymap.set("n", "<leader>k", vim.diagnostic.open_float, opts)

                  local client = vim.lsp.get_client_by_id(args.data.client_id)
                  if client and client:supports_method("textDocument/completion") then
                    vim.lsp.completion.enable(true, client.id, args.buf)
                  end
                end
              '';
            }
          ];

          # lsp.nix: one entry per language, nvim-lspconfig supplies the defaults
          startPlugins = [ pkgs.vimPlugins.nvim-lspconfig ];
          lsp.servers = {
            lua_ls = { };
            ts_ls.settings.suggestionActions.enabled = false;
            astro.init_options.typescript.tsdk = "${pkgs.typescript}/lib/node_modules/typescript/lib";
            qmlls = {
              cmd = [
                "qmlls"
                "-E"
                "-I"
                "${pkgs.kdePackages.qtdeclarative}/lib/qt-6/qml"
                "-I"
                "${pkgs.quickshell}/lib/qt-6/qml"
              ];
              filetypes = [ "qml" ];
            };
            rust_analyzer = { };
            nib = {
              cmd = [
                "nib"
                "lsp"
              ];
              filetypes = [ "nix" ];
              root_markers = [
                "nib.toml"
                "flake.nix"
                ".git"
              ];
            };
            gleam = { };
            mdx_analyzer = { };
            omnisharp = { };
            gdscript = { };
          };
          filetype.extension.mdx = "mdx";

          # on neovim's PATH: what plugins shell out to, then the language servers
          extraPackages = [
            pkgs.git
            pkgs.ripgrep
            pkgs.fd

            pkgs.lua-language-server
            pkgs.typescript-language-server
            pkgs.typescript
            pkgs.astro-language-server
            pkgs.kdePackages.qtdeclarative
            pkgs.rust-analyzer
            apps.nib
            pkgs.nixfmt
            pkgs.gleam
            pkgs.mdx-language-server
            pkgs.omnisharp-roslyn
          ];

          # treesitter.lua
          treesitter = {
            enable = true;
            grammars = pkgs.vimPlugins.nvim-treesitter.allGrammars;
            indent.enable = false;
          };

          # mini-icons.lua
          mini.icons.enable = true;
          luaConfigRC.mini-icons-mock = entryAfter [ "pluginConfigs" ] ''
            MiniIcons.mock_nvim_web_devicons()
          '';

          # mini-files.lua
          mini.files = {
            enable = true;
            setupOpts = {
              windows = {
                preview = true;
                max_number = 3;
              };
              mappings.mark_goto = "`";
            };
          };

          # flash.lua: only `s`, like before
          utility.motion.flash-nvim = {
            enable = true;
            mappings = {
              jump = "s";
              treesitter = null;
              remote = null;
              treesitter_search = null;
              toggle = null;
            };
          };

          lazy.plugins = {
            # alpha.lua
            alpha-nvim = {
              package = pkgs.vimPlugins.alpha-nvim;
              after = ''
                local dashboard = require("alpha.themes.dashboard")
                local header_gap = 2

                dashboard.section.header.val = vim.split(
                  [[
                ⠀⠀⠀⠀⠀⠀⢀⣿⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
                ⠀⠀⠀⠀⠀⢀⣾⣿⡇⠀⠀⠀⠀⠀⢀⣼⡇⠀⠀
                ⠀⠀⠀⠀⠀⣸⣿⣿⣿⠀⠀⠀⠀⣴⣿⣿⠇⠀⠀
                ⠀⠀⠀⠀⢠⣿⣿⣿⣇⠀⠀⢀⣾⣿⣿⣿⠀⠀⠀
                ⠀⠀⠀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠀⠀⠀
                ⠀⠀⢰⡿⠉⠀⡜⣿⣿⣿⡿⠿⢿⣿⣿⡃⠀⠀⠀
                ⠒⠒⠸⣿⣄⡘⣃⣿⣿⡟⢰⠃⠀⢹⣿⡇⠀⠀⠀
                ⠚⠉⠀⠊⠻⣿⣿⣿⣿⣿⣮⣤⣤⣿⡟⠁⠘⠠⠁
                ⠀⠀⠀⠠⠀⠀⠈⠙⠛⠛⠛⠛⠛⠁⠀⠒⠤⠀⠀]],
                  "\n"
                )
                dashboard.section.buttons.val = {
                  dashboard.button("f", "λ > Find File", "<cmd>FFFFind<cr>"),
                  dashboard.button("n", "λ > New File", "<cmd>ene | startinsert<cr>"),
                  dashboard.button("q", "λ > Quit", "<cmd>qa<cr>"),
                }
                for _, button in ipairs(dashboard.section.buttons.val) do
                  button.opts.width = 22
                end

                dashboard.config.layout = {
                  {
                    type = "padding",
                    val = function()
                      local content = #dashboard.section.header.val + header_gap + #dashboard.section.buttons.val * 2 - 1
                      return math.max(0, math.floor((vim.fn.winheight(0) - content) / 2))
                    end,
                  },
                  dashboard.section.header,
                  { type = "padding", val = header_gap },
                  dashboard.section.buttons,
                }
                require("alpha").setup(dashboard.config)
              '';
            };

            # fff.lua
            "fff.nvim" = {
              package = pkgs.vimPlugins.fff-nvim;
              cmd = [
                "FFFFind"
                "FFFResume"
              ];
              keys = [
                {
                  key = "<leader><space>";
                  mode = "n";
                  action = ''function() require("fff").find_files() end'';
                  lua = true;
                  desc = "Find Files";
                }
                {
                  key = "<leader>/";
                  mode = "n";
                  action = ''function() require("fff").live_grep() end'';
                  lua = true;
                  desc = "Live Grep";
                }
              ];
              after = ''require("fff").setup({})'';
            };

            # blink-pairs.lua
            "blink.pairs" = {
              package = pkgs.vimPlugins.blink-pairs;
              event = "DeferredUIEnter";
              after = ''require("blink.pairs").setup({})'';
            };
          };
        };
      }
    )
  ];
}).neovim
