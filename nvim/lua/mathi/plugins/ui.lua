-- Aspecto: temas, statusline, dashboard, which-key, snacks
function ColorMyPencils(color)
	vim.cmd.colorscheme(color or "tokyonight-storm")
end

local doom_header = {
	"",
	"=================     ===============     ===============   ========  ========",
	"\\\\ . . . . . . .\\\\   //. . . . . . .\\\\   //. . . . . . .\\\\  \\\\. . .\\\\// . . //",
	"||. . ._____. . .|| ||. . ._____. . .|| ||. . ._____. . .|| || . . .\\/ . . .||",
	"|| . .||   ||. . || || . .||   ||. . || || . .||   ||. . || ||. . . . . . . ||",
	"||. . ||   || . .|| ||. . ||   || . .|| ||. . ||   || . .|| || . | . . . . .||",
	"|| . .||   ||. _-|| ||-_ .||   ||. . || || . .||   ||. _-|| ||-_.|\\ . . . . ||",
	"||. . ||   ||-'  || ||  `-||   || . .|| ||. . ||   ||-'  || ||  `|\\_ . .|. .||",
	"|| . _||   ||    || ||    ||   ||_ . || || . _||   ||    || ||   |\\ `-_/| . ||",
	"||_-' ||  .|/    || ||    \\|.  || `-_|| ||_-' ||  .|/    || ||   | \\  / |-_.||",
	"||    ||_-'      || ||      `-_||    || ||    ||_-'      || ||   | \\  / |  `||",
	"||    `'         || ||         `'    || ||    `'         || ||   | \\  / |   ||",
	"||            .===' `===.         .==='.`===.         .===' /==. |  \\/  |   ||",
	"||         .=='   \\_|-_ `===. .==='   _|_   `===. .===' _-|/   `==  \\/  |   ||",
	"||      .=='    _-'    `-_  `='    _-'   `-_    `='  _-'   `-_  /|  \\/  |   ||",
	"||   .=='    _-'          `-__\\._-'         `-_./__-'         `' |. /|  |   ||",
	"||.=='    _-'                                                     `' |  /==.||",
	"=='    _-'                        N E O V I M                         \\/   `==",
	"\\   _-'                                                                `-_   /",
	" `''                                                                      ``'",
	"",
}

return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = { transparent = true },
		config = function(_, opts)
			require("tokyonight").setup(opts)
			ColorMyPencils("tokyonight-storm")
		end,
	},
	-- Temas alternativos: se cargan solos al hacer :colorscheme <nombre>
	{
		"NTBBloodbath/doom-one.nvim",
		lazy = true,
		init = function()
			vim.g.doom_one_cursor_coloring = true
			vim.g.doom_one_terminal_colors = true
			vim.g.doom_one_enable_treesitter = true
			vim.g.doom_one_transparent_background = true
			vim.g.doom_one_plugin_telescope = true
			vim.g.doom_one_plugin_whichkey = true
			vim.g.doom_one_plugin_dashboard = true
		end,
	},
	{
		"rose-pine/neovim",
		name = "rose-pine",
		lazy = true,
		opts = { styles = { transparency = true } },
	},

	{
		"nvim-lualine/lualine.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			options = {
				theme = "auto",
				globalstatus = true, -- una sola barra, como el modeline de Doom
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
			},
			sections = {
				lualine_a = { "mode" },
				lualine_b = { "branch", "diff", "diagnostics" },
				lualine_c = { { "filename", path = 1 } },
				lualine_x = {
					{ function() return require("mathi.ai").statusline() end, color = { fg = "#ff9e64", gui = "bold" } },
					"lsp_status",
					"filetype",
				},
				lualine_y = { "progress" },
				lualine_z = { "location" },
			},
		},
	},

	{
		"nvimdev/dashboard-nvim",
		event = "VimEnter",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			theme = "doom",
			config = {
				header = doom_header,
				center = {
					{ icon = "  ", desc = "Buscar archivo", key = "f", key_format = " SPC f f", action = "Telescope find_files" },
					{ icon = "  ", desc = "Recientes", key = "r", key_format = " SPC f r", action = "Telescope oldfiles" },
					{ icon = "  ", desc = "Buscar en el proyecto", key = "s", key_format = " SPC s p", action = "Telescope live_grep" },
					{ icon = "  ", desc = "Lazygit", key = "g", key_format = " SPC g g", action = function() Snacks.lazygit() end },
					{ icon = "  ", desc = "Config", key = "c", action = "Telescope find_files cwd=" .. vim.fn.stdpath("config") },
					{ icon = "󰒲  ", desc = "Lazy", key = "l", action = "Lazy" },
					{ icon = "  ", desc = "Salir", key = "q", key_format = " SPC q q", action = "qa" },
				},
				footer = function()
					local stats = require("lazy").stats()
					return { "", "⚡ " .. stats.loaded .. "/" .. stats.count .. " plugins en " .. math.floor(stats.startuptime) .. " ms" }
				end,
			},
		},
	},

	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "classic", -- abajo a lo ancho, como Doom
			spec = {
				{ "<leader>a", group = "IA" },
				{ "<leader>b", group = "Buffer" },
				{ "<leader>c", group = "Código" },
				{ "<leader>f", group = "Archivo" },
				{ "<leader>g", group = "Git" },
				{ "<leader>h", group = "Ayuda / Harpoon" },
				{ "<leader>o", group = "Abrir" },
				{ "<leader>p", group = "Proyecto" },
				{ "<leader>q", group = "Salir" },
				{ "<leader>s", group = "Buscar" },
				{ "<leader>t", group = "Toggles" },
				{ "<leader>w", group = "Ventana" },
			},
		},
		keys = {
			{ "<leader>?", function() require("which-key").show({ global = false }) end, desc = "Atajos del buffer" },
		},
	},

	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		---@type snacks.Config
		opts = {
			input = { enabled = true },
			notifier = { enabled = true },
			scroll = { enabled = true },
			lazygit = { enabled = true },
		},
		keys = {
			{ "<leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },
			{ "<leader>lg", function() Snacks.lazygit() end, desc = "Lazygit" },
			{
				"<leader>hg",
				function()
					Snacks.terminal.open({ vim.fn.stdpath("config") .. "/bin/gohelp" }, {
						win = { position = "float", width = 0.9, height = 0.9, border = "rounded", title = " Go " },
					})
				end,
				desc = "Go: ejemplos y documentación",
			},
			{ "<leader>hm", function() Snacks.notifier.show_history() end, desc = "Historial de mensajes" },
		},
		init = function()
			-- Toggles estilo Doom (SPC t ...), aparecen en which-key con su estado
			vim.api.nvim_create_autocmd("User", {
				pattern = "VeryLazy",
				callback = function()
					Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>tw")
					Snacks.toggle.option("relativenumber", { name = "Números relativos" }):map("<leader>tr")
					Snacks.toggle.line_number():map("<leader>tn")
					Snacks.toggle.diagnostics():map("<leader>td")
					Snacks.toggle.inlay_hints():map("<leader>ti")
					Snacks.toggle({
						name = "Formatear al guardar",
						get = function() return not vim.g.disable_autoformat end,
						set = function(on) vim.g.disable_autoformat = not on end,
					}):map("<leader>tf")
					Snacks.toggle({
						name = "IA",
						get = function() return require("mathi.ai").enabled() end,
						set = function(on) require("mathi.ai").set(on) end,
					}):map("<leader>ta")
				end,
			})
		end,
	},
}
