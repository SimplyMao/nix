return {
    "nvim-lspconfig",
    lazy = false,
    after = function()
        vim.api.nvim_create_autocmd("LspAttach", {
            group = vim.api.nvim_create_augroup("mao_lsp", { clear = true }),
            callback = function(args)
                local opts = { noremap = true, silent = true, buffer = args.buf }

                vim.keymap.set("v", "F", vim.lsp.buf.format, opts)
                vim.keymap.set("n", "<leader>F", vim.lsp.buf.format, opts)
                vim.keymap.set("n", "<leader>k", vim.diagnostic.open_float, opts)
                vim.keymap.set("n", "<space>q", vim.diagnostic.setloclist, opts)

                local client = vim.lsp.get_client_by_id(args.data.client_id)
                if client and client:supports_method("textDocument/formatting", args.buf) then
                    vim.api.nvim_create_autocmd("BufWritePre", {
                        group = vim.api.nvim_create_augroup("mao_format_" .. args.buf, { clear = true }),
                        buffer = args.buf,
                        callback = function()
                            vim.lsp.buf.format({ bufnr = args.buf, timeout_ms = 2000 })
                        end,
                    })
                end
            end,
        })
    end,
}
