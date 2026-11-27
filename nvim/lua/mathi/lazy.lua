local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	vim.fn.system({
		"git", "clone", "--filter=blob:none", "--branch=stable",
		"https://github.com/folke/lazy.nvim.git", lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

-- Cada archivo de lua/mathi/plugins/ devuelve una lista de specs.
-- Para agregar un plugin: sumá una entrada al archivo del tema que corresponda.
require("lazy").setup({
	spec = { { import = "mathi.plugins" } },
	install = { colorscheme = { "tokyonight-storm" } },
	change_detection = { notify = false },
})
