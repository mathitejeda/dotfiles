-- IA: CodeCompanion hablando con Claude Code por ACP (Agent Client Protocol).
-- APAGADA POR DEFECTO. SPC t a (o :AI on) la prende; el estado se recuerda entre sesiones.
--
-- Por qué no usa `keys`/`cmd` de lazy: esos triggers cargarían el plugin aunque la IA
-- esté apagada. Los atajos se definen a mano y pasan por ai.guard().
--
-- Requisitos (fuera de nvim):
--   npm i -g --prefix ~/.local @agentclientprotocol/claude-agent-acp
--   auth: el login de Claude Code, o `claude setup-token` y exportar CLAUDE_CODE_OAUTH_TOKEN
local function load()
	require("lazy").load({ plugins = { "codecompanion.nvim" } })
end

return {
	{
		"olimorris/codecompanion.nvim",
		lazy = true,
		dependencies = { "nvim-lua/plenary.nvim", "nvim-treesitter/nvim-treesitter" },
		init = function()
			local ai = require("mathi.ai")
			local map = vim.keymap.set

			map("n", "<leader>aa", ai.guard(function() load(); vim.cmd("CodeCompanionChat Toggle") end), { desc = "Chat" })
			map("v", "<leader>aa", ai.guard(function() load(); vim.cmd("'<,'>CodeCompanionChat Add") end), { desc = "Mandar selección al chat" })
			map({ "n", "v" }, "<leader>ap", ai.guard(function() load(); vim.cmd("CodeCompanionActions") end), { desc = "Acciones" })
			map("n", "<leader>an", ai.guard(function() load(); vim.cmd("CodeCompanionChat") end), { desc = "Chat nuevo" })

			-- Si quedó prendida de la sesión anterior, cargarla después del arranque
			vim.api.nvim_create_autocmd("User", {
				pattern = "VeryLazy",
				once = true,
				callback = function()
					if ai.enabled() then load() end
				end,
			})
		end,
		opts = {
			interactions = {
				-- "sonnet" se matchea contra las opciones de modelo que expone el agente por ACP
				chat = { adapter = { name = "claude_code", model = "sonnet" } },
			},
			display = {
				-- Panel a la derecha, como el agent panel de Zed
				chat = { window = { layout = "vertical", position = "right", width = 0.35 } },
			},
		},
	},
}
