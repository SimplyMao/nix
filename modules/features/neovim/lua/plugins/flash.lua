return {
    "flash.nvim",
    keys = {
        {
            "s",
            function()
                require("flash").jump()
            end,
            mode = { "n", "x", "o" },
            desc = "Flash",
        },
    },
    after = function()
        require("flash").setup()
    end,
}
