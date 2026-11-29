return {
    "fzf-lua",
    cmd = "FzfLua",
    keys = {
        { "<leader><space>", function() require("fzf-lua").files() end, desc = "Find Files" },
        { "<leader>/", function() require("fzf-lua").live_grep() end, desc = "Live Grep" },
        { "<leader>fb", function() require("fzf-lua").buffers() end, desc = "Buffers" },
        { "<leader>fr", function() require("fzf-lua").oldfiles() end, desc = "Recent Files" },
        { "<leader>fh", function() require("fzf-lua").helptags() end, desc = "Help Tags" },
        { "<leader>fw", function() require("fzf-lua").grep_cword() end, desc = "Grep Word Under Cursor" },
    },
    after = function()
        require("fzf-lua").setup({})
    end,
}
