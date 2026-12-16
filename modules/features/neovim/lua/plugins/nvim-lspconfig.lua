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

                local client = vim.lsp.get_client_by_id(args.data.client_id)
                if client and client:supports_method("textDocument/completion") then
                    vim.lsp.completion.enable(true, client.id, args.buf)
                end
            end,
        })
    end,
}
