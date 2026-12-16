return {
    "fzf-lua",
    cmd = "FzfLua",
    keys = {
        { "<leader><space>", function() require("fzf-lua").files() end, desc = "Find Files" },
        { "<leader>/", function() require("fzf-lua").live_grep() end, desc = "Live Grep" },
    },
    before = function()
        require("lz.n").trigger_load("mini.icons")
    end,
    after = function()
        require("fzf-lua").setup({})
    end,
}
