-- Git: lazygit (vía snacks, en plugins/ui.lua) como "magit", fugitive para lo puntual
return {
	{
		"tpope/vim-fugitive",
		cmd = { "Git", "G", "Gvdiffsplit" },
		keys = {
			{ "<leader>gs", "<cmd>Git<cr>", desc = "Status (fugitive)" },
			{ "<leader>gd", "<cmd>Gvdiffsplit<cr>", desc = "Diff" },
			{ "<leader>gb", "<cmd>Git blame<cr>", desc = "Blame" },
			{ "<leader>gc", "<cmd>Git commit<cr>", desc = "Commit" },
			{ "<leader>gp", "<cmd>Git push<cr>", desc = "Push" },
			{ "<leader>gl", "<cmd>Git pull<cr>", desc = "Pull" },
		},
	},
}
