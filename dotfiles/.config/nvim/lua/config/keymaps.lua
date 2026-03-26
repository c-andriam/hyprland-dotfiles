-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
o.tabstop = 4       -- Nombre de colonnes pour une tabulation
o.softtabstop = 4   -- Nombre de colonnes pour la touche Tab en mode insertion
o.shiftwidth = 4    -- Nombre de colonnes pour l'indentation (shift)
o.expandtab = false  -- Convertir les tabulations en espaces

-- Activer l'indentation automatique
o.smartindent = true   -- Indentation intelligente
o.autoindent = true    -- Indentation automatique en fonction de la ligne précédente
o.cindent = true      -- Indentation pour les langages comme C, C++, etc.
