-- LSP, completado y formateo.
-- Los servidores se configuran con la API nativa (vim.lsp.config / vim.lsp.enable).
-- Mason solo instala binarios; mason-lspconfig habilita solo lo que Mason instaló.
return {
	{
		"neovim/nvim-lspconfig", -- trae las configs por defecto de cada servidor
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			{ "mason-org/mason.nvim", opts = {} },
			"mason-org/mason-lspconfig.nvim",
			"WhoIsSethDaniel/mason-tool-installer.nvim",
			"saghen/blink.cmp",
			{ "j-hui/fidget.nvim", opts = {} },
		},
		config = function()
			-- Capacidades de blink para todos los servidores
			vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })

			vim.lsp.config("gopls", {
				settings = {
					gopls = {
						gofumpt = true,
						staticcheck = true,
						usePlaceholders = true,
						analyses = { unusedparams = true, shadow = true },
						hints = {
							assignVariableTypes = true,
							compositeLiteralFields = true,
							parameterNames = true,
							rangeVariableTypes = true,
						},
					},
				},
			})

			vim.lsp.config("perlnavigator", {
				settings = {
					perlnavigator = {
						perlPath = "perl",
						enableWarnings = true,
						perlcriticEnabled = true,
						perlimportsLintEnabled = true,
					},
				},
			})

			-- Servidores y herramientas que Mason mantiene instalados
			require("mason-tool-installer").setup({
				ensure_installed = { "lua-language-server", "gopls", "perlnavigator", "goimports", "gofumpt", "stylua" },
			})
			-- stylua tiene modo LSP pero ya lo usa conform; no levantarlo como servidor
			require("mason-lspconfig").setup({ automatic_enable = { exclude = { "stylua" } } })
		end,
	},

	-- Tipos de la API de nvim para lua_ls (reemplaza el hack de workspace.library)
	{ "folke/lazydev.nvim", ft = "lua", opts = {} },

	{
		"saghen/blink.cmp",
		version = "1.*", -- usa el binario precompilado del matcher fuzzy
		dependencies = {
			{
				"L3MON4D3/LuaSnip",
				version = "v2.*",
				dependencies = { "rafamadriz/friendly-snippets" },
				config = function()
					require("luasnip.loaders.from_vscode").lazy_load()
					require("mathi.snippets")
				end,
			},
		},
		---@module 'blink.cmp'
		---@type blink.cmp.Config
		opts = {
			-- Enter confirma, C-n/C-p navegan, C-space abre, C-e cancela
			keymap = { preset = "enter" },
			snippets = { preset = "luasnip" },
			completion = {
				documentation = { auto_show = true, auto_show_delay_ms = 300 },
				list = { selection = { preselect = false } },
			},
			signature = { enabled = true },
			sources = {
				default = { "lazydev", "lsp", "path", "snippets", "buffer" },
				providers = {
					lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 },
				},
			},
		},
	},

	{
		"stevearc/conform.nvim",
		event = "BufWritePre",
		cmd = "ConformInfo",
		keys = {
			{ "<leader>cf", function() require("conform").format({ async = true }) end, mode = { "n", "v" }, desc = "Formatear" },
		},
		opts = {
			formatters_by_ft = {
				go = { "goimports", "gofumpt" },
				lua = { "stylua" },
			},
			-- Si no hay formatter definido usa el del LSP
			default_format_opts = { lsp_format = "fallback" },
			-- Formatear al guardar solo en estos lenguajes (SPC t f lo apaga)
			format_on_save = function(buf)
				if vim.g.disable_autoformat then return end
				if not vim.tbl_contains({ "go" }, vim.bo[buf].filetype) then return end
				return { timeout_ms = 1000 }
			end,
		},
	},
}
