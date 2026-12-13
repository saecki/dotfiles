local tth = require("typst-test-helper")
local wk = require("which-key.config")
local util = require("util")

local M = {}

local function on_attach(buf)
    wk.add({
        buffer = buf,
        { "<leader>it",  group = "Typst" },
        { "<leader>itt", tth.map_run_this(),                desc = "Run test" },
        { "<leader>its", tth.map_run_this({ "--scale=4" }), desc = "Run test scale=4" },
        { "<leader>itu", tth.map_run_this({ "--update" }),  desc = "Update ref" },
        { "<leader>itr", tth.open_render,                   desc = "Open render" },
        { "<leader>ith", tth.open_html,                     desc = "Open html" },
        { "<leader>itH", tth.read_html,                     desc = "Read html" },
        { "<leader>itp", tth.open_pdf,                      desc = "Open pdf" },
        { "<leader>itP", tth.read_pdftags,                  desc = "Read pdftags" },
        { "<leader>itv", tth.open_svg,                      desc = "Open svg" },
        { "<leader>itV", tth.read_svg,                      desc = "Read svg" },
    })
end

function M.setup()
    tth.setup({
        on_attach = on_attach,
        default_program = util.is_mac and "open" or "identity",
        programs = {
            identity = { "identity" },
            open = { "open" },
        },
    })
end

return M
