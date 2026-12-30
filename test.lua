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
vim.cmd.colorscheme("vespertine-miami-morning")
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

-- Generated files must match the palette.
local tmp = vim.fn.tempname()
arg = { tmp }
dofile(root .. "/build.lua")
for path in vim.fs.dir(tmp, { depth = 2 }) do
  if vim.fn.isdirectory(tmp .. "/" .. path) == 0 then
    local same = vim.deep_equal(vim.fn.readfile(tmp .. "/" .. path), vim.fn.readfile(root .. "/" .. path))
    assert(same, path .. " is out of date, run: nvim -l build.lua")
  end
end
print("ok")
