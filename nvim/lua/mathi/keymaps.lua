-- Atajos generales que no dependen de ningún plugin.
-- Esquema estilo Doom: SPC <grupo> <acción>. Los grupos se nombran en plugins/ui.lua (which-key).
--   SPC b buffers   SPC c código   SPC f archivos   SPC g git   SPC h ayuda
--   SPC o abrir     SPC q salir    SPC s buscar     SPC t toggles   SPC w ventanas
--   SPC a IA (apagada por defecto, SPC t a la prende)
local map = vim.keymap.set

-- Escape como evil-escape de Doom
map("i", "jk", "<Esc>", { desc = "Salir de insert" })
map("i", "<C-c>", "<Esc>")

-- Mover selección
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Bajar selección" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Subir selección" })

-- Unir líneas sin mover el cursor (J quedó para ventanas)
map("n", "gJ", "mzJ`z", { desc = "Unir líneas" })

-- Centrar al saltar
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Registros
map("x", "<leader>p", [["_dP]], { desc = "Pegar sin pisar el registro" })
map({ "n", "v" }, "<leader>y", [["+y]], { desc = "Copiar al portapapeles" })
map("n", "<leader>Y", [["+Y]], { desc = "Copiar línea al portapapeles" })
map({ "n", "v" }, "<leader>d", [["_d]], { desc = "Borrar sin copiar" })

map("n", "Q", "<nop>")

-- Comentarios (nativo: gc / gcc)
map("n", "<leader>/", "gcc", { desc = "Comentar línea", remap = true })
map("v", "<leader>/", "gc", { desc = "Comentar selección", remap = true })

-- Quickfix / location list: nativo con ]q [q ]l [l

-- Archivos
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Guardar" })
map("n", "<leader>fs", "<cmd>w<cr>", { desc = "Guardar" })
map("n", "<leader>fx", "<cmd>!chmod +x %<cr>", { silent = true, desc = "Hacer ejecutable" })
map("n", "<leader>pv", vim.cmd.Ex, { desc = "Netrw" })

-- Buscar y reemplazar la palabra bajo el cursor
map("n", "<leader>sr", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Reemplazar palabra" })

-- Ventanas: H/J/K/L para moverse, SPC w para el resto (como Doom)
map("n", "H", "<C-w>h", { desc = "Ventana izquierda" })
map("n", "J", "<C-w>j", { desc = "Ventana abajo" })
-- K también sale al panel de tmux de arriba, porque con LSP C-k pasa a ser el hover
map("n", "K", "<cmd>TmuxNavigateUp<cr>", { desc = "Ventana / panel arriba" })
map("n", "L", "<C-w>l", { desc = "Ventana derecha" })
map("n", "<leader>wh", "<C-w>s", { desc = "Split horizontal" })
map("n", "<leader>wv", "<C-w>v", { desc = "Split vertical" })
map("n", "<leader>wc", "<cmd>q<cr>", { desc = "Cerrar ventana" })
map("n", "<leader>wo", "<C-w>o", { desc = "Cerrar las demás" })
map("n", "<leader>w=", "<C-w>=", { desc = "Igualar tamaños" })
map("n", "<leader>wq", "<cmd>wq<cr>", { desc = "Guardar y cerrar" })

-- Buffers
map("n", "<leader>bn", "<cmd>bnext<cr>", { desc = "Buffer siguiente" })
map("n", "<leader>bp", "<cmd>bprev<cr>", { desc = "Buffer anterior" })
map("n", "<leader>bk", "<cmd>bdelete<cr>", { desc = "Cerrar buffer" })

-- Salir
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Salir" })
map("n", "<leader>qQ", "<cmd>qa!<cr>", { desc = "Salir sin guardar" })

-- Código / LSP (los defaults de 0.11+: grn renombrar, gra acciones, grr referencias, gri implementación)
local function hover() vim.lsp.buf.hover({ border = "rounded" }) end
map("n", "gh", hover, { desc = "Documentación (hover)" })
-- C-k: documentación de lo que está bajo el cursor (otra vez C-k entra al float, q lo cierra).
-- Solo en buffers con LSP; en el resto sigue siendo TmuxNavigateUp (plugins/editor.lua).
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("mathi-lsp-hover", { clear = true }),
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client and client:supports_method("textDocument/hover") then
			map("n", "<C-k>", hover, { buffer = ev.buf, desc = "Documentación (hover)" })
		end
	end,
})
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Acciones de código" })
map("n", "<leader>cr", vim.lsp.buf.rename, { desc = "Renombrar" })
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Diagnóstico de la línea" })

-- Terminal
map("t", "<C-q>", "<C-\\><C-n>", { desc = "Salir de modo terminal" })
map("n", "<leader>ot", function()
	vim.cmd.new()
	vim.cmd.term()
	vim.cmd.wincmd("J")
	vim.api.nvim_win_set_height(0, 10)
	vim.cmd.startinsert()
end, { desc = "Terminal abajo" })
