-- Navegación y edición: telescope, harpoon, mini, treesitter, tmux, undotree
return {
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		},
		cmd = "Telescope",
		keys = {
			-- Estilo Doom
			{ "<leader><space>", "<cmd>Telescope find_files<cr>", desc = "Buscar archivo" },
			{ "<leader>,", "<cmd>Telescope buffers<cr>", desc = "Cambiar de buffer" },
			{ "<leader>:", "<cmd>Telescope commands<cr>", desc = "Comandos (M-x)" },
			{ "<leader>'", "<cmd>Telescope resume<cr>", desc = "Retomar última búsqueda" },
			-- Archivos
			{ "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Buscar archivo" },
			{ "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recientes" },
			{ "<leader>pf", "<cmd>Telescope find_files<cr>", desc = "Buscar archivo" },
			{ "<C-p>", "<cmd>Telescope git_files<cr>", desc = "Archivos de git" },
			-- Buffers
			{ "<leader>bb", "<cmd>Telescope buffers<cr>", desc = "Buffers abiertos" },
			{ "<leader>bs", function() require("telescope.builtin").live_grep({ grep_open_files = true }) end, desc = "Buscar en buffers abiertos" },
			-- Buscar
			{ "<leader>sp", "<cmd>Telescope live_grep<cr>", desc = "Buscar en el proyecto" },
			{ "<leader>sw", "<cmd>Telescope grep_string<cr>", desc = "Buscar palabra" },
			{ "<leader>sb", "<cmd>Telescope current_buffer_fuzzy_find<cr>", desc = "Buscar en el buffer" },
			{ "<leader>ss", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Símbolos del archivo" },
			{ "<leader>sS", "<cmd>Telescope lsp_dynamic_workspace_symbols<cr>", desc = "Símbolos del proyecto" },
			{ "<leader>sd", "<cmd>Telescope diagnostics<cr>", desc = "Diagnósticos" },
			{ "<leader>ps", function() require("telescope.builtin").grep_string({ search = vim.fn.input("Grep > ") }) end, desc = "Grep" },
			-- Ayuda
			{ "<leader>hh", "<cmd>Telescope help_tags<cr>", desc = "Ayuda" },
			{ "<leader>hk", "<cmd>Telescope keymaps<cr>", desc = "Atajos" },
			{ "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Ayuda" },
		},
		config = function()
			require("telescope").setup({
				defaults = { layout_strategy = "bottom_pane", sorting_strategy = "ascending" },
				pickers = {
					find_files = { theme = "ivy" },
					buffers = { theme = "ivy", ignore_current_buffer = true, sort_lastused = true },
				},
			})
			require("telescope").load_extension("fzf")
		end,
	},

	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		dependencies = { "nvim-lua/plenary.nvim" },
		keys = function()
			local h = function() return require("harpoon") end
			local keys = {
				{ "<leader>ha", function() h():list():add() end, desc = "Harpoon: agregar" },
				{ "<C-e>", function() h().ui:toggle_quick_menu(h():list()) end, desc = "Harpoon: menú" },
				{ "<leader>hp", function() h():list():prev() end, desc = "Harpoon: anterior" },
				{ "<leader>hn", function() h():list():next() end, desc = "Harpoon: siguiente" },
			}
			for i = 1, 4 do
				table.insert(keys, { "<leader>" .. i, function() h():list():select(i) end, desc = "Harpoon " .. i })
			end
			return keys
		end,
		config = function() require("harpoon"):setup() end,
	},

	{
		"nvim-mini/mini.nvim",
		version = false,
		event = "VeryLazy",
		keys = {
			{ "<leader>.", function() require("mini.files").open(vim.api.nvim_buf_get_name(0)) end, desc = "Explorador (archivo actual)" },
			{ "<leader>of", function() require("mini.files").open() end, desc = "Explorador" },
			{ "<leader>go", function() require("mini.diff").toggle_overlay() end, desc = "Diff overlay" },
		},
		config = function()
			require("mini.ai").setup()
			require("mini.surround").setup()
			require("mini.pairs").setup()
			require("mini.indentscope").setup()
			require("mini.files").setup()
			require("mini.diff").setup()
		end,
	},

	{
		-- Rama main: la nueva API. Necesita el CLI tree-sitter para compilar parsers.
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter").install({
				"c", "lua", "vim", "vimdoc", "query", "javascript", "typescript",
				"markdown", "markdown_inline", "json", "yaml", "sql", "bash", "fish",
				"go", "gomod", "gosum", "perl",
			})
			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("mathi-treesitter", { clear = true }),
				callback = function(ev)
					if pcall(vim.treesitter.start, ev.buf) then
						vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end,
			})
		end,
	},

	-- C-h/j/k/l se mueve entre ventanas de nvim Y paneles de tmux (la otra mitad está en .tmux.conf)
	{
		"christoomey/vim-tmux-navigator",
		cmd = { "TmuxNavigateLeft", "TmuxNavigateDown", "TmuxNavigateUp", "TmuxNavigateRight" },
		keys = {
			{ "<C-h>", "<cmd>TmuxNavigateLeft<cr>" },
			{ "<C-j>", "<cmd>TmuxNavigateDown<cr>" },
			{ "<C-k>", "<cmd>TmuxNavigateUp<cr>" },
			{ "<C-l>", "<cmd>TmuxNavigateRight<cr>" },
		},
	},

	{
		"mbbill/undotree",
		keys = { { "<leader>u", "<cmd>UndotreeToggle<cr>", desc = "Undotree" } },
	},
}
