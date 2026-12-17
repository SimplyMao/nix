return {
    "fff.nvim",
    cmd = { "FFFFind", "FFFResume" },
    keys = {
        {
            "<leader><space>",
            function()
                require("fff").find_files()
            end,
            desc = "Find Files",
        },
        {
            "<leader>/",
            function()
                require("fff").live_grep()
            end,
            desc = "Live Grep",
        },
    },
    before = function()
        require("lz.n").trigger_load("mini.icons")
    end,
    after = function()
        require("fff").setup({})
    end,
}
