return {
    "alpha-nvim",
    after = function()
        local dashboard = require("alpha.themes.dashboard")
        local header_gap = 2

        dashboard.section.header.val = vim.split(
            [[
⠀⠀⠀⠀⠀⠀⢀⣿⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⢀⣾⣿⡇⠀⠀⠀⠀⠀⢀⣼⡇⠀⠀
⠀⠀⠀⠀⠀⣸⣿⣿⣿⠀⠀⠀⠀⣴⣿⣿⠇⠀⠀
⠀⠀⠀⠀⢠⣿⣿⣿⣇⠀⠀⢀⣾⣿⣿⣿⠀⠀⠀
⠀⠀⠀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠀⠀⠀
⠀⠀⢰⡿⠉⠀⡜⣿⣿⣿⡿⠿⢿⣿⣿⡃⠀⠀⠀
⠒⠒⠸⣿⣄⡘⣃⣿⣿⡟⢰⠃⠀⢹⣿⡇⠀⠀⠀
⠚⠉⠀⠊⠻⣿⣿⣿⣿⣿⣮⣤⣤⣿⡟⠁⠘⠠⠁
⠀⠀⠀⠠⠀⠀⠈⠙⠛⠛⠛⠛⠛⠁⠀⠒⠤⠀⠀]],
            "\n"
        )
        dashboard.section.buttons.val = {
            dashboard.button(
                "f",
                "λ > Find File",
                "<cmd>lua require('lz.n').trigger_load('fff.nvim'); require('fff').find_files()<cr>"
            ),
            dashboard.button("n", "λ > New File", "<cmd>ene | startinsert<cr>"),
            dashboard.button("q", "λ > Quit", "<cmd>qa<cr>"),
        }
        for _, button in ipairs(dashboard.section.buttons.val) do
            button.opts.width = 22
        end

        dashboard.config.layout = {
            {
                type = "padding",
                val = function()
                    local content = #dashboard.section.header.val + header_gap + #dashboard.section.buttons.val * 2 - 1
                    return math.max(0, math.floor((vim.fn.winheight(0) - content) / 2))
                end,
            },
            dashboard.section.header,
            { type = "padding", val = header_gap },
            dashboard.section.buttons,
        }
        require("alpha").setup(dashboard.config)
    end,
}
