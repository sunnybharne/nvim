local c = require("config.matrix_palette")

local function badge(color)
  return { fg = c.canvas, bg = color, gui = "bold" }
end

return {
  normal = {
    a = badge(c.accent),
    b = { fg = c.text, bg = c.active_row },
    c = { fg = c.text, bg = c.toolbar },
  },
  insert = { a = badge(c.string) },
  visual = { a = badge(c.type) },
  replace = { a = badge(c.error) },
  command = { a = badge(c.number) },
  terminal = { a = badge(c.focus) },
  inactive = { c = { fg = c.muted, bg = c.toolbar } },
}
