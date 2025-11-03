return {
	"trotux/tairiki.nvim",
	lazy = false,
	priority = 1000, -- recommended if you use tairiki as your default theme
	config = function()
        local tairiki = require('tairiki')

		tairiki.setup({
            transparent          = true,
            colors = function(c, opts)
                c.bright_orange = "#ff8800" -- define a new color
                c.light_green = '#afd787'         -- redefine an existing color
                c.light_blue  = '#87afd7'

                if opts.palette == "light" then
                    -- slightly adjust an existing color
                    c.blue = require("tairiki.util").darken(c.blue, 0.9)
                end
            end,

            highlights = function(hl, c, opts)
               -- hl.StatusLine = { bg = '#444444', fg = '#d0d0d0'}
                hl.CursorLine = { fg = c.none, bg = '#000000' }
                hl.CursorColumn = { fg = c.none, bg = '#000000' }
                hl.Pmenu        = { fg = c.fg1, bg = c.bg1 }
                hl.PmenuSel     = { fg = c.bg, bg = c.light_blue }
                hl["@keyword.function.lua"] = "Function"
                hl["@lsp.type.parameter.lua"] = "Type"
                hl["@keyword.vim"] = { fg = c.light_orange }
                -- hl["@lsp.type.variable"] = { fg = c.light_red }
--[[
                hl.Number = { fg = c.red }
                hl.Float = "Number" -- strings are treated as highlight links
                hl["@keyword"] = { fg = c.green }
                hl["@string"] = { fg = c.bright_orange, bg = c.blue, bold = true }
                hl["@function"] = { fg = c.red, sp = c.cyan, underline = true, italic = true }
                hl["@function.builtin"] = { fg = '#0059ff' }
]]--
            end,
        })
	
        vim.cmd("colorscheme tairiki-evening")
	end,
}
