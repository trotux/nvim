vim.cmd("let g:netrw_liststyle = 3")

local opt = vim.opt
local b = vim.bo        				   -- buffer-scoped options

opt.relativenumber = true
opt.number = true

vim.lsp.set_log_level("debug")

--[[
vim.g.clipboard = {
  name = 'OSC 52',
  copy = {
    ['+'] = require('vim.ui.clipboard.osc52').copy '+',
    ['*'] = require('vim.ui.clipboard.osc52').copy '*',
  },
  paste = {
    ['+'] = require('vim.ui.clipboard.osc52').paste '+',
    ['*'] = require('vim.ui.clipboard.osc52').paste '*',
  },
}
]]--

-----------------------------------------------------------
-- General
-----------------------------------------------------------
-- g.mapleader = ';'                         -- change leader to a comma
-- o.mouse = 'a'                          -- enable mouse support
b.swapfile = false                        -- don't use swapfile
opt.backup = false 	                       -- creates a backup file

-- o.clipboard = "unnamedplus"               -- allows neovim to access the system clipboard
opt.clipboard:append("unnamedplus")       -- use system clipboard as default register
opt.cmdheight = 2                           -- more space in the neovim command line for displaying messages
opt.colorcolumn = "100"                     -- fix indentline for now
opt.conceallevel = 0                        -- so that `` is visible in markdown files
opt.fileencoding = "utf-8"                  -- the encoding written to a file
-- o.timeoutlen = 500                        -- time to wait for a mapped sequence to complete (in milliseconds)
opt.title = true                            -- set the title of window to the value of the titlestring
opt.titlestring = "%<%F%=%l/%L - nvim"      -- what the title of the window will be set to
-- opt.undodir = CACHE_PATH .. "/undo"         -- set an undo directory
opt.undofile = true                         -- enable persisten undo
opt.updatetime = 300                        -- faster completion
opt.writebackup = false                     -- if a file is being edited by another program (or was written to file while editing with another program), it is not allowed to be edited
-- o.pumheight = 10                          -- pop up menu height
opt.textwidth = 120

opt.listchars = { space = '_', tab = '>~' }

-- tabs & indentation
opt.tabstop = 4 -- 2 spaces for tabs (prettier default)
opt.shiftwidth = 4 -- 2 spaces for indent width
opt.expandtab = true -- expand tab to spaces
opt.autoindent = true -- copy indent from current line when starting new one

opt.wrap = false

-- search settings
opt.hlsearch = true                         -- highlight all matches on previous search pattern
opt.ignorecase = true -- ignore case when searching
opt.smartcase = true -- if you include mixed case in your search, assumes you want case-sensitive

opt.cursorline = true

-- turn on termguicolors for tokyonight colorscheme to work
-- (have to use iterm2 or any other true color terminal)
opt.termguicolors = true
opt.background = "dark" -- colorschemes that can be light or dark will be made dark
opt.signcolumn = "yes" -- show sign column so that text doesn't shift

-- backspace
opt.backspace = "indent,eol,start" -- allow backspace on indent, end of line or insert mode start position


-- split windows
opt.splitright = true -- split vertical window to the right
opt.splitbelow = true -- split horizontal window to the bottom


vim.b.disable_autoformat = true
vim.g.disable_autoformat = true

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		--		local client = vim.lsp.get_client_by_id(args.data.client_id)
		--		client.server_capabilities.semanticTokensProvider = nil
	end,
})

