-- 1. Basics
vim.opt.termguicolors = true
vim.opt.background = "dark" -- or "light" if using a light theme

-- 2. Load Matugen Colors
-- We wrap this in a pcall so nvim doesn't crash if the file is missing
local status, m = pcall(require, "matugen_colors")
if not status then
    print("Matugen colors not found. Run matugen first.")
    return
end

local c = m.colors
local hl = vim.api.nvim_set_hl

-- 3. Apply Highlights
-- UI Elements
hl(0, "Normal", { fg = c.fg, bg = "none" }) -- "none" for transparent background
hl(0, "NormalFloat", { fg = c.fg, bg = c.surface })
hl(0, "LineNr", { fg = c.accent })
hl(0, "CursorLine", { bg = c.surface })
hl(0, "CursorLineNr", { fg = c.primary, bold = true })
hl(0, "Visual", { bg = c.active, fg = c.on_active })
hl(0, "Pmenu", { bg = c.surface, fg = c.fg })
hl(0, "PmenuSel", { bg = c.primary, fg = c.bg })

-- Syntax Highlighting (Basic matching)
hl(0, "Comment", { fg = c.accent, italic = true })
hl(0, "Constant", { fg = c.warn })
hl(0, "String", { fg = c.primary })
hl(0, "Function", { fg = c.primary, bold = true })
hl(0, "Keyword", { fg = c.accent, bold = true })
hl(0, "Statement", { fg = c.primary })
hl(0, "Type", { fg = c.warn })

-- Search & Folds
hl(0, "Search", { bg = c.active, fg = c.on_active })
hl(0, "Folded", { bg = c.surface, fg = c.accent })

print("Matugen Theme Loaded!")

