return {
    "mini.files",
    keys = {
        {
            "<leader>e",
            function()
                MiniFiles.open(vim.api.nvim_buf_get_name(0), false)
            end,
            desc = "Open mini.files at current file",
        },
    },
    before = function()
        require("lz.n").trigger_load("mini.icons")
    end,
    after = function()
        require("mini.files").setup({
            windows = {
                preview = true,
                max_number = 3,
            },
            mappings = {
                mark_goto = "`",
            },
        })
    end,
}
