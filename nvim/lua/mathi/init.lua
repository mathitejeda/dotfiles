-- Punto de entrada. El orden importa: leader antes que cualquier plugin.
--   options.lua  -> opciones de vim
--   keymaps.lua  -> atajos generales (los de cada plugin viven en su spec)
--   ai.lua       -> estado del toggle de IA (apagada por defecto)
--   lazy.lua     -> bootstrap de lazy.nvim, carga todo lua/mathi/plugins/*.lua
require("mathi.options")
require("mathi.keymaps")
require("mathi.ai")
require("mathi.lazy")
