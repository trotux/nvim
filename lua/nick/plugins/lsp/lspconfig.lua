return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
		{ "antosha417/nvim-lsp-file-operations", config = true },
		{ "folke/neodev.nvim", opts = {} },
	},

	config = function()
		-- import cmp-nvim-lsp plugin
		local cmp_nvim_lsp = require("cmp_nvim_lsp")

        -- Define a specific configuration for clangd
        vim.lsp.config.clangd = {
            cmd = {
                'clangd',
                '--background-index',
                '--enable-config',
            --    '--log=verbose',
                '--header-insertion=iwyu'
            },
            root_markers = { 'compile_commands.json', 'compile_flags.txt' },
            filetypes = { 'c', 'cpp', 'h', 'hpp' },
            on_attach = function(client, bufnr)
                -- set up keybindings or other functions when the server attaches
                -- e.g., vim.keymap.set('n', 'K', vim.lsp.buf.hover, { buffer = bufnr })
            end,
        }

        -- Enable the clangd LSP, which will use the configuration above
        vim.lsp.enable({ 'clangd' })

		-- used to enable autocompletion (assign to every lsp server config)
		local capabilities = cmp_nvim_lsp.default_capabilities()
	end,
}
