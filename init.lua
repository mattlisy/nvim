-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Setup lazy.nvim
require("lazy").setup({
	{
		"vimwiki/vimwiki", 	
		init = function() 
			vim.g.vimwiki_list = {
				{
					path = "~/vimwiki",
					syntax = "markdown",
					exit = ".md",
				},
			}
		end, 
	},
	{ "hrsh7th/nvim-cmp"
}, 
{ "hrsh7th/cmp-nvim-lsp" 
}, 
{ "hrsh7th/cmp-buffer" 
}, 
{ "hrsh7th/cmp-path" 
}, 
{ "neovim/nvim-lspconfig"
}, 

{"nvim-treesitter/nvim-treesitter", branch = 'master', lazy = false, build = ":TSUpdate"}, 
{ "nvim-mini/mini.files", 
config = function() 
	require("mini.files").setup()
end
},
-- automatically check for plugin updates
checker = { enabled = true },
})

vim.opt.relativenumber = true 
vim.cmd("syntax on")
vim.cmd("colorscheme wildcharm")
local cmp = require("cmp")
cmp.setup({
	mapping = cmp.mapping.preset.insert({
		['<Tab>'] = cmp.mapping.select_next_item(),
		['<S-Tab>'] = cmp.mapping.select_prev_item(),
		['<CR>'] = cmp.mapping.confirm({ select = true }),
	}), 
	sources = {
		{ name = 'nvim_lsp' },
		{ name = 'buffer' },
		{ name = 'path' },
	},
})
vim.opt.list = true
vim.opt.listchars = {
	tab = '» ',
	trail = '➤',    -- U+00B7 MIDDLE DOT
	space = '·',    -- U+27A4 BLACK RIGHTWARDS ARROWHEAD
}

vim.keymap.set("n", '<C-f>', require("mini.files").open)

-- Define highlight groups with desired colors
vim.cmd('highlight TabHighlight guibg=None guifg=Red')
vim.cmd('highlight SpaceHighlight guibg=None guifg=Green')
-- Highlight tabs (ASCII 9) and spaces (ASCII 32)
vim.fn.matchadd('TabHighlight', '\t')
vim.fn.matchadd('SpaceHighlight', ' ')

--lsps
vim.lsp.enable('pyright')
vim.lsp.enable('clangd')
vim.lsp.enable('gopls')

vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	callback = function()
		vim.bo.expandtab = false
		vim.bo.tabstop = 2
		vim.bo.shiftwidth = 2
		vim.bo.softtabstop = 2
	end
})

