local p = require("vespertine.palette")[vim.o.background]

local function mode(color)
  return {
    a = { fg = p.bg, bg = color, gui = "bold" },
    b = { fg = p.fg, bg = p.bg_popup },
    c = { fg = p.fg_secondary, bg = p.bg_sidebar },
  }
end

return {
  normal = mode(p.mode_normal),
  insert = mode(p.mode_insert),
  visual = mode(p.mode_visual),
  replace = mode(p.mode_replace),
  command = mode(p.mode_command),
  terminal = mode(p.mode_terminal),
  inactive = {
    a = { fg = p.fg_muted, bg = p.bg_sidebar },
    b = { fg = p.fg_muted, bg = p.bg_sidebar },
    c = { fg = p.fg_muted, bg = p.bg_sidebar },
  },
}
