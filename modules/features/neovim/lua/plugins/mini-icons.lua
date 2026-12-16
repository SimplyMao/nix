return {
    "mini.icons",
    -- Also loaded by fzf-lua and mini.files before they start
    event = { "InsertEnter", "CmdlineEnter" },
    after = function()
        require("mini.icons").setup()
        MiniIcons.mock_nvim_web_devicons()
    end,
}
