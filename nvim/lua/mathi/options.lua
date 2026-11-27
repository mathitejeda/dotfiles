vim.g.mapleader = " "
vim.g.maplocalleader = ","

local opt = vim.opt

opt.guicursor = "n-v-c-sm:block,i-ci-ve:ver25-blinkon1,r-cr-o:hor20"

-- Números
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"

-- Indentación
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = false

opt.wrap = true
opt.scrolloff = 8
opt.isfname:append("@-@")
opt.list = true

-- Splits como en Doom: a la derecha y abajo
opt.splitright = true
opt.splitbelow = true

-- Búsqueda
opt.hlsearch = false
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true

-- Archivos
opt.swapfile = false
opt.backup = false
opt.undodir = vim.fn.expand("~/.vim/undodir")
opt.undofile = true

opt.termguicolors = true
opt.updatetime = 250
opt.timeoutlen = 300 -- which-key aparece rápido, como en Doom

-- Folding nativo con treesitter (reemplaza a nvim-ufo)
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldtext = ""
opt.foldlevel = 99
opt.foldlevelstart = 99

-- Links de orgmode / markdown
opt.conceallevel = 2
opt.concealcursor = "nc"

-- Diagnósticos: texto al final de la línea, float con borde al pedirlo (SPC c d)
vim.diagnostic.config({
	virtual_text = { spacing = 2, prefix = "●" },
	severity_sort = true,
	float = { border = "rounded", source = true },
})

-- Sin números en las terminales
vim.api.nvim_create_autocmd("TermOpen", {
	group = vim.api.nvim_create_augroup("mathi-term-open", { clear = true }),
	callback = function()
		vim.opt_local.number = false
		vim.opt_local.relativenumber = false
	end,
})

-- Resaltar lo que se copia
vim.api.nvim_create_autocmd("TextYankPost", {
	group = vim.api.nvim_create_augroup("mathi-yank", { clear = true }),
	callback = function() vim.hl.on_yank() end,
})
