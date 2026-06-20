local colors = require('matrix-pro.colors')
local config = require('matrix-pro.config')
local highlights = require('matrix-pro.highlights')

local M = {}

local function set_terminal_colors(palette)
  for index, value in ipairs(palette.terminal) do
    vim.g['terminal_color_' .. (index - 1)] = value
  end
  vim.g.terminal_color_background = palette.background
  vim.g.terminal_color_foreground = palette.foreground
end

local function apply_overrides()
  local overrides = type(config.overrides) == 'function' and config.overrides() or config.overrides
  if type(overrides) ~= 'table' then
    return
  end

  for group, parameters in pairs(overrides) do
    vim.api.nvim_set_hl(0, group, parameters)
  end
end

---@param values table|nil
function M.setup(values)
  setmetatable(config, { __index = vim.tbl_extend('force', config.defaults, values or {}) })
end

function M.colorscheme()
  vim.o.background = 'dark'
  vim.o.termguicolors = true
  vim.cmd('hi clear')
  if vim.fn.exists('syntax_on') == 1 then
    vim.cmd('syntax reset')
  end

  local palette = colors.get()
  if config.terminal then
    set_terminal_colors(palette)
  end

  local groups = highlights.get_groups(palette, config)
  for group, parameters in pairs(groups) do
    vim.api.nvim_set_hl(0, group, parameters)
  end

  vim.g.colors_name = 'matrix-pro'
  apply_overrides()
end

return M
