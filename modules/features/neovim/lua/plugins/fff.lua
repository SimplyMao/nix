return {
    "fff.nvim",
    keys = {
        {
            "<leader><space>",
            function()
                require("fff").find_files()
            end,
            desc = "Find Files",
        },
    },
}
