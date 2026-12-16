return {
    "nvim-treesitter",
    event = "FileType",
    after = function()
        -- Start on the buffer whose FileType loaded the plugin, then on later ones
        pcall(vim.treesitter.start)
        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("mao_treesitter", { clear = true }),
            callback = function(args)
                pcall(vim.treesitter.start, args.buf)
            end,
        })
    end,
}
