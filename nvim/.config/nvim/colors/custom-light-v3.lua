-- Reset colors
vim.cmd("highlight clear")
vim.opt.background = "light"
vim.g.colors_name = "custom-light-v3"

---@param name string
---@param val vim.api.keyset.highlight
local hl = function(name, val)
	vim.api.nvim_set_hl(0, name, val)
end

local colors = {
	gray050 = "#FCFCFC",
	gray100 = "#E1E1E1",
	gray200 = "#CFCFCF",
	gray300 = "#B1B1B1",
	gray400 = "#9E9E9E",
	gray500 = "#7E7E7E",
	gray600 = "#626262",
	gray700 = "#515151",
	gray800 = "#3B3B3B",
	gray900 = "#222222",
	blue050 = "#E0E8F9",
	blue100 = "#BED0F7",
	blue200 = "#98AEEB",
	blue300 = "#7B93DB",
	blue400 = "#647ACB",
	blue500 = "#4C63B6",
	blue600 = "#4055A8",
	blue700 = "#35469C",
	blue800 = "#2D3A8C",
	blue900 = "#19216C",
	green050 = "#E3F9E5",
	green100 = "#C1EAC5",
	green200 = "#A3D9A5",
	green300 = "#7BC47F",
	green400 = "#57AE5B",
	green500 = "#3F9142",
	green600 = "#2F8132",
	green700 = "#207227",
	green800 = "#0E5814",
	green900 = "#05400A",
	red050 = "#FFE3E3",
	red100 = "#FFBDBD",
	red200 = "#FF9B9B",
	red300 = "#F86A6A",
	red400 = "#EF4E4E",
	red500 = "#E12D39",
	red600 = "#CF1124",
	red700 = "#AB091E",
	red800 = "#8A041A",
	red900 = "#610316",
	purple050 = "#FDEBFF",
	purple100 = "#F8C4FE",
	purple200 = "#F48FFF",
	purple300 = "#F368FC",
	purple400 = "#ED47ED",
	purple500 = "#E019D0",
	purple600 = "#CB10B8",
	purple700 = "#B30BA3",
	purple800 = "#960888",
	purple900 = "#6E0560",
	yellow050 = "#FFFBEA",
	yellow100 = "#FFF3C4",
	yellow150 = "#FEEFB3",
	yellow200 = "#FCE588",
	yellow300 = "#FADB5F",
	yellow400 = "#F7C948",
	yellow500 = "#F0B429",
	yellow600 = "#DE911D",
	yellow700 = "#CB6E17",
	yellow800 = "#B44D12",
	yellow900 = "#8D2B0B",
}

-- Editor interface
hl("Normal", { bg = colors.gray050, fg = colors.gray900 })
hl("NormalNC", { link = "Normal" })
hl("NormalFloat", { link = "Normal" })

hl("Cursor", { bg = colors.gray900, fg = colors.gray050 })
hl("CursorLine", { bg = colors.gray100 })

hl("WinSeparator", { fg = colors.gray400 })
hl("VertSplit", { link = "WinSeparator" })

hl("FloatBorder", { fg = colors.gray900 })
hl("FloatShadow", { bg = colors.gray200 })
hl("FloatShadowThrough", { link = "FloatShadow" })

hl("SignColumn", { fg = colors.gray500 })
hl("LineNr", { fg = colors.gray500 })
hl("CursorLineNr", { fg = colors.gray900 })

hl("NonText", { fg = colors.gray400 })
hl("SpecialKey", { link = "NonText" })

hl("Pmenu", { fg = colors.gray900, bg = colors.gray200 })
hl("PmenuSel", { fg = colors.gray050, bg = colors.gray900 })
hl("PmenuSbar", { fg = colors.gray900, bg = colors.gray300 })

hl("StatusLine", { fg = colors.gray900, bg = colors.gray100 })
hl("StatusLineNC", { link = "StatusLine" })
hl("StatusLineAlt", { fg = colors.gray050, bg = colors.blue800 })
hl("ModeMsg", { fg = colors.gray900 })

hl("CmpItemKindDefault", { fg = colors.blue700 })
hl("Question", { fg = colors.gray900 })
hl("Title", { fg = colors.gray900, bold = true })
hl("TabLineSel", { fg = colors.gray900, bg = colors.gray050, bold = true })
hl("Directory", { fg = colors.gray900 })

-- Search
hl("Search", { bg = colors.yellow150 })
hl("CurSearch", { bg = colors.yellow300, fg = colors.gray900 })
hl("IncSearch", { link = "CurSearch" })

-- Selection
hl("Visual", { bg = colors.blue050 })
hl("VisualNOS", { link = "Visual" })
hl("MatchParen", { fg = colors.gray900, bg = colors.blue100 })

-- Git
hl("DiffAdd", { fg = colors.gray900, bg = colors.green050 })
hl("DiffChange", { fg = colors.gray900, bg = colors.blue050 })
hl("DiffDelete", { fg = colors.gray900, bg = colors.red050 })
hl("Added", { fg = colors.green600 })
hl("Changed", { fg = colors.blue600 })
hl("Removed", { fg = colors.red600 })
hl("GitSignsDeleteInline", { fg = colors.gray900, bg = colors.red100 })
hl("GitSignsAddInline", { fg = colors.gray900, bg = colors.green100 })
hl("NeoTreeGitModified", { fg = colors.blue600 })

-- Diagnostics
hl("OkMsg", { fg = colors.gray900 })
hl("MoreMsg", { fg = colors.gray900 })
hl("WarningMsg", { fg = colors.yellow600, bold = true })
hl("ErrorMsg", { fg = colors.red500, bold = true })
hl("DiagnosticUnnecessary", { fg = colors.gray500 })
hl("DiagnosticInfo", { fg = colors.gray600 })
hl("DiagnosticOk", { fg = colors.green700 })
hl("DiagnosticHint", { fg = colors.blue600 })
hl("DiagnosticWarn", { link = "WarningMsg" })
hl("DiagnosticError", { link = "ErrorMsg" })

-- 1. Declarations are blue
hl("Declaration", { fg = colors.blue700 })
hl("@lsp.mod.declaration", { link = "Declaration" })
hl("@private-property-declaration", { link = "Declaration" })
hl("@tag.html", { link = "Declaration" })
hl("@tag.angular", { link = "Declaration" })
hl("@tag.astro", { link = "Declaration" })
hl("@function.method.typescript", { link = "Declaration" })
-- hl("@lsp.typemod.property.declaration.typescript", { link = "Declaration" })

-- 2. Strings are green
hl("String", { fg = colors.green700 })
hl("Character", { link = "String" })

-- 3. Constants are purple
hl("Constant", { fg = colors.purple800 })
hl("Number", { link = "Constant" })
hl("Boolean", { link = "Constant" })
hl("Float", { link = "Constant" })
-- hl("@lsp.typemod.property.readonly.typescript", { link = "Constant" })

-- 4. Comments are dark-red
hl("Comment", { fg = colors.red800 })
hl("SpecialComment", { fg = colors.red600 })
hl("Todo", { link = "SpecialComment" })
hl("Error", { link = "SpecialComment" })
hl("@keyword.jsdoc", { link = "SpecialComment" })

-- 5. Delimiters are dimmed
hl("Delimiter", { fg = colors.gray400 })
hl("@tag.delimiter.html", { link = "Delimiter" })
hl("@tag.delimiter.angular", { link = "Delimiter" })
hl("@constructor.lua", { link = "Delimiter" })

-- 6. The rest is base color
hl("BaseColor", {})
hl("Function", { link = "BaseColor" })
hl("Identifier", { link = "BaseColor" })
hl("Type", { link = "BaseColor" })
hl("Special", { link = "BaseColor" })
hl("Statement", { link = "BaseColor" })
hl("Operator", { link = "BaseColor" })
hl("Keyword", { link = "BaseColor" })
hl("Exception", { link = "BaseColor" })
hl("Conditional", { link = "BaseColor" })
hl("Repeat", { link = "BaseColor" })
hl("Label", { link = "BaseColor" })
hl("@variable", { link = "BaseColor" })
hl("@lsp", { link = "BaseColor" })
hl("@markup.link.label.html", { link = "BaseColor" })

-- Markdown
hl("@markup.list.checked", { fg = colors.green900, bg = colors.green200 })
hl("@markup.list.unchecked", { fg = colors.red900, bg = colors.red200 })
