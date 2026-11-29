return {
    "blink.pairs",
    event = "DeferredUIEnter",
    after = function()
        require("blink.pairs").setup({})
    end,
}
