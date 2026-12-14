-- Native message/cmdline UI (experimental in 0.13). With cmdheight=0, send
-- messages to the floating msg window instead of the hidden cmdline.
require("vim._core.ui2").enable({ msg = { targets = "msg" } })

require("opts")
require("keymap")
require("lz.n").load("plugins")
