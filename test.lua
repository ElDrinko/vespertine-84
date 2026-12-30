-- Run: nvim --clean -l test.lua
local root = vim.fs.dirname(vim.fs.abspath(debug.getinfo(1, "S").source:sub(2)))
vim.opt.rtp:prepend(root)
local palettes = require("vespertine.palette")

local function check(mode)
  local p = palettes[mode]
  assert(vim.o.background == mode, "background is not " .. mode)
  assert(vim.g.colors_name == "vespertine")
  local normal = vim.api.nvim_get_hl(0, { name = "Normal" })
  assert(("#%06X"):format(normal.bg) == p.bg, "wrong background for " .. mode)
  assert(vim.g.terminal_color_1 == p.terminal[1])
  local line = dofile(root .. "/lua/lualine/themes/vespertine.lua")
  assert(line.normal.a.bg == p.cyan and line.normal.c.bg == p.bg_sidebar)
end

vim.cmd.colorscheme("vespertine-nightdrive")
check("dark")
vim.cmd.colorscheme("vespertine-daybreak")
check("light")
vim.o.background = "dark" -- must switch mode without a new :colorscheme
check("dark")
vim.cmd.colorscheme("vespertine")
check("dark")

-- Neovim links these to the generic Special unless the theme sets them.
for capture, role in pairs({
  ["attribute.builtin"] = "attribute",
  ["constructor.lua"] = "punctuation",
  ["keyword.directive"] = "preprocessor",
  ["markup.list.checked"] = "ok",
  ["markup.list.unchecked"] = "fg_muted",
  ["module.builtin"] = "module",
  ["tag.delimiter"] = "delimiter",
  ["variable.parameter.builtin"] = "parameter",
}) do
  local fg = vim.api.nvim_get_hl(0, { name = "@" .. capture, link = false }).fg
  assert(fg and ("#%06X"):format(fg) == palettes.dark[role], "wrong color for @" .. capture)
end

-- A misspelled palette key would silently drop a color.
for mode, palette in pairs(palettes) do
  palettes[mode] = setmetatable(palette, {
    __index = function(_, key)
      error("unknown palette key: " .. key)
    end,
  })
  require("vespertine").load(mode)
end

-- tmux expands #F and #D in styles, so its colors must be lowercase.
for _, file in ipairs(vim.fn.glob(root .. "/tmux/*.conf", true, true)) do
  assert(not table.concat(vim.fn.readfile(file), "\n"):find("#%x*[A-F]"), file .. " has uppercase colors")
end

-- Text must be readable: 4.5 is the WCAG minimum for normal text.
local function luminance(hex)
  local sum = 0
  for i, weight in ipairs({ 0.2126, 0.7152, 0.0722 }) do
    local c = tonumber(hex:sub(2 * i, 2 * i + 1), 16) / 255
    sum = sum + weight * (c <= 0.04045 and c / 12.92 or ((c + 0.055) / 1.055) ^ 2.4)
  end
  return sum
end
local function contrast(fg, bg)
  local a, b = luminance(fg), luminance(bg)
  return (math.max(a, b) + 0.05) / (math.min(a, b) + 0.05)
end
for mode, p in pairs(palettes) do
  local function readable(fg, bg, what)
    local ratio = contrast(fg, bg)
    assert(ratio >= 4.5, ("%s %s: contrast is only %.2f"):format(mode, what, ratio))
  end
  local text = { "fg", "fg_secondary", "fg_muted", "comment", "red", "orange", "yellow", "green", "teal", "cyan", "blue", "indigo", "purple", "pink", "peach" }
  for _, bg in ipairs({ "bg", "bg_float", "bg_sidebar", "bg_popup", "bg_highlight" }) do
    for _, fg in ipairs(text) do
      readable(p[fg], p[bg], fg .. " on " .. bg)
    end
  end
  for fg, bg in pairs({ fg = "bg_selection", error = "error_bg", warning = "warn_bg", info = "info_bg", hint = "hint_bg", search_fg = "search_bg", search_current_fg = "search_current_bg" }) do
    readable(p[fg], p[bg], fg .. " on " .. bg)
  end
  for i = 1, 15 do -- 0 is black, which is not used for text on its own
    readable(p.terminal[i], p.bg, "terminal color " .. i)
  end
end

-- The contrast table in DESIGN.md must match the palette.
local design = table.concat(vim.fn.readfile(root .. "/DESIGN.md"), "\n")
local function documented(metric, ratio)
  local row = ("| %s | %.2f:1 | %.2f:1 |"):format(metric, ratio(palettes.dark), ratio(palettes.light))
  assert(design:find(row, 1, true), "DESIGN.md is out of date, it should say: " .. row)
end
local function syntax_on(bg)
  return function(p)
    local lowest = math.huge
    for _, role in ipairs({
      "keyword", "exception", "preprocessor", "module", "type", "type_parameter", "function_name", "function_builtin", "variable",
      "parameter", "property", "constant", "string", "escape", "operator", "tag", "attribute", "deprecated", "comment",
    }) do
      lowest = math.min(lowest, contrast(p[role], p[bg]))
    end
    return lowest
  end
end
documented("Primary foreground", function(p)
  return contrast(p.fg, p.bg)
end)
documented("Minimum for syntax", syntax_on("bg"))
documented("Minimum on the cursor line", syntax_on("bg_highlight"))
documented("Minimum for diagnostics", function(p)
  return math.min(contrast(p.error, p.error_bg), contrast(p.warning, p.warn_bg), contrast(p.info, p.info_bg), contrast(p.hint, p.hint_bg))
end)

-- Generated files must match the palette.
local tmp = vim.fn.tempname()
arg = { tmp }
dofile(root .. "/build.lua")
for path in vim.fs.dir(tmp, { depth = 3 }) do
  if vim.fn.isdirectory(tmp .. "/" .. path) == 0 then
    local same = vim.deep_equal(vim.fn.readfile(tmp .. "/" .. path), vim.fn.readfile(root .. "/" .. path))
    assert(same, path .. " is out of date, run: nvim -l build.lua")
  end
end
print("ok")
