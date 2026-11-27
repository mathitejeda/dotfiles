-- Notas: orgmode y markdown
return {
	{
		"nvim-orgmode/orgmode",
		dependencies = { "akinsho/org-bullets.nvim" },
		ft = { "org" },
		keys = { { "<leader>oa", desc = "Org agenda" }, { "<leader>oc", desc = "Org capture" } },
		config = function()
			require("orgmode").setup({
				org_agenda_files = "~/orgfiles/**/*",
				org_default_notes_file = "~/notes/index.org",
				org_todo_keywords = { "TODO(t)", "CURSO(e)", "COMMIT(c)", "REV(r)", "PROD(p)", "BLOCKED(b)", "|", "DONE(d)" },
			})
			require("org-bullets").setup()
		end,
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = { "markdown", "codecompanion" },
		dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" },
		---@module 'render-markdown'
		---@type render.md.UserConfig
		opts = { file_types = { "markdown", "codecompanion" } },
	},
}
