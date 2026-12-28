-- config/matugen/templates/nvim/colors.lua
local c = {
  bg      = "{{colors.surface.default.hex}}",
  bg_alt  = "{{colors.surface_container.default.hex}}",
  bg_high = "{{colors.surface_container_high.default.hex}}",
  fg      = "{{colors.on_surface.default.hex}}",
  fg_dim  = "{{colors.on_surface_variant.default.hex}}",
  muted   = "{{colors.outline.default.hex}}",
  border  = "{{colors.outline_variant.default.hex}}",
  primary = "{{colors.primary.default.hex}}",
  second  = "{{colors.secondary.default.hex}}",
  third   = "{{colors.tertiary.default.hex}}",
  sel     = "{{colors.primary_container.default.hex}}",
  on_sel  = "{{colors.on_primary_container.default.hex}}",
  error   = "{{colors.error.default.hex}}",
}

local function paint(opts, groups)
  for _, name in ipairs(groups) do
    vim.api.nvim_set_hl(0, name, opts)
  end
end

-- editor
paint({ fg = c.fg, bg = c.bg }, { "Normal", "NormalNC", "SignColumn", "EndOfBuffer" })
paint({ fg = c.muted, bg = c.bg }, { "LineNr" })
paint({ fg = c.primary, bold = true }, { "CursorLineNr", "Title" })
paint({ bg = c.bg_high }, { "CursorLine", "ColorColumn" })
paint({ fg = c.on_sel, bg = c.sel }, { "Visual", "Search", "PmenuSel", "TelescopeSelection" })
paint({ fg = c.bg, bg = c.primary }, { "IncSearch", "CurSearch" })
paint({ fg = c.border }, { "WinSeparator" })
paint({ fg = c.fg_dim, bg = c.bg_alt }, { "StatusLine", "StatusLineNC", "TabLine", "TabLineFill" })

-- popups and Telescope
paint({ fg = c.fg, bg = c.bg_alt }, { "NormalFloat", "Pmenu", "TelescopeNormal" })
paint({ fg = c.border, bg = c.bg_alt }, { "FloatBorder", "TelescopeBorder" })
paint({ fg = c.primary, bold = true }, { "TelescopeMatching", "TelescopeTitle" })

-- file tree (Neo-tree)
paint({ fg = c.fg, bg = c.bg_alt }, { "NeoTreeNormal", "NeoTreeNormalNC", "NeoTreeEndOfBuffer" })
paint({ fg = c.primary }, { "NeoTreeDirectoryIcon", "NeoTreeDirectoryName", "Directory" })
paint({ fg = c.primary, bold = true }, { "NeoTreeRootName" })
paint({ fg = c.fg }, { "NeoTreeFileName" })
paint({ fg = c.muted }, { "NeoTreeIndentMarker", "NeoTreeDotfile" })
paint({ fg = c.third }, { "NeoTreeGitModified", "NeoTreeGitUntracked" })
paint({ bg = c.bg_high }, { "NeoTreeCursorLine" })
paint({ fg = c.border, bg = c.bg }, { "NeoTreeWinSeparator" })

-- syntax
paint({ fg = c.muted, italic = true }, { "Comment", "@comment" })
paint({ fg = c.primary }, { "Function", "@function", "@function.call", "@function.method" })
paint({ fg = c.third }, { "Keyword", "Statement", "Conditional", "Repeat", "@keyword" })
paint({ fg = c.second }, { "String", "@string" })
paint({ fg = c.third, bold = true }, { "Constant", "Number", "Boolean", "@constant", "@number" })
paint({ fg = c.second, bold = true }, { "Type", "@type" })
paint({ fg = c.fg }, { "Identifier", "@variable" })
paint({ fg = c.fg_dim }, { "Operator", "Delimiter", "@punctuation" })

-- diagnostics
paint({ fg = c.error }, { "Error", "ErrorMsg", "DiagnosticError" })
paint({ fg = c.third }, { "DiagnosticWarn", "WarningMsg" })
paint({ fg = c.second }, { "DiagnosticInfo", "DiagnosticHint" })
