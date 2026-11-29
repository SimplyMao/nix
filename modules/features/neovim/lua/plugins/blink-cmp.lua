return {
    "blink.cmp",
    lazy = false,

    after = function()
        require("blink.cmp").setup({
            keymap = {
                preset = "super-tab",
            },

            cmdline = {
                keymap = { preset = "inherit" },
                completion = { menu = { auto_show = true } },
            },

            appearance = {
                nerd_font_variant = "mono",
            },

            completion = {
                trigger = {},
                documentation = {
                    auto_show = true,
                    window = { border = "single" },
                },
                menu = {
                    border = "none",
                    draw = {
                        columns = { { "kind_icon" }, { "label", gap = 1 } },
                        components = {
                            label = {
                                text = function(ctx)
                                    return require("colorful-menu").blink_components_text(ctx)
                                end,
                                highlight = function(ctx)
                                    return require("colorful-menu").blink_components_highlight(ctx)
                                end,
                            },

                            kind_icon = {
                                text = function(ctx)
                                    local icon
                                    if ctx.source_name == "Path" then
                                        icon = require("mini.icons").get("file", ctx.label)
                                    else
                                        icon = require("mini.icons").get("lsp", ctx.kind)
                                    end
                                    return icon .. ctx.icon_gap
                                end,

                                highlight = function(ctx)
                                    local _, hl
                                    if ctx.source_name == "Path" then
                                        _, hl = require("mini.icons").get("file", ctx.label)
                                    else
                                        _, hl = require("mini.icons").get("lsp", ctx.kind)
                                    end
                                    return hl
                                end,
                            },
                        },
                    },
                },
            },

            sources = {
                default = { "lsp", "path", "snippets", "buffer" },
            },

            fuzzy = {
                implementation = "prefer_rust_with_warning",
            },
        })
    end,
}
