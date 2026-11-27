-- Toggle global de IA. Apagada por defecto.
-- El estado se guarda en un archivo (~/.local/state/nvim/ai_enabled): si existe, la IA está prendida.
-- Así sobrevive a reinicios y no depende de ningún plugin.
--
--   :AI on | off | toggle   o   SPC t a
--
-- Apagada significa: CodeCompanion no se carga, sus atajos no hacen nada,
-- y si estaba corriendo se cierran los chats (lo que mata el proceso del agente).
local M = {}

local flag = vim.fn.stdpath("state") .. "/ai_enabled"

function M.enabled()
	return vim.uv.fs_stat(flag) ~= nil
end

local function close_chats()
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].filetype == "codecompanion" then
			pcall(vim.api.nvim_buf_delete, buf, { force = true })
		end
	end
end

function M.set(on)
	if on then
		local f = io.open(flag, "w")
		if f then f:close() end
		require("lazy").load({ plugins = { "codecompanion.nvim" } })
		vim.notify("IA prendida", vim.log.levels.INFO, { title = "IA" })
	else
		os.remove(flag)
		close_chats()
		vim.notify("IA apagada", vim.log.levels.WARN, { title = "IA" })
	end
	vim.cmd.redrawstatus()
end

function M.toggle()
	M.set(not M.enabled())
end

-- Envuelve una acción para que solo corra con la IA prendida.
function M.guard(fn)
	return function(...)
		if not M.enabled() then
			vim.notify("La IA está apagada (SPC t a para prenderla)", vim.log.levels.WARN, { title = "IA" })
			return
		end
		return fn(...)
	end
end

-- Componente para lualine: muestra un indicador solo cuando está prendida.
function M.statusline()
	return M.enabled() and "󰚩 IA" or ""
end

vim.api.nvim_create_user_command("AI", function(o)
	local arg = o.args
	if arg == "on" then M.set(true)
	elseif arg == "off" then M.set(false)
	else M.toggle() end
end, { nargs = "?", complete = function() return { "on", "off", "toggle" } end, desc = "Prender/apagar la IA" })

return M
