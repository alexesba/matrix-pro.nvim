--- Phosphor-green CRT palette for Matrix Pro.
local M = {
  terminal_black = '#022B00',
  phosphor_dark = '#034000',
  phosphor_bright = '#0BFF00',
  phosphor_glow = '#5FFF50',
  alert_red = '#FF3600',
  terminal = {
    '#034000',
    '#FF3600',
    '#0BFF00',
    '#5FFF50',
    '#0BFF00',
    '#5FFF50',
    '#5FFF50',
    '#0BFF00',
    '#034000',
    '#FF3600',
    '#5FFF50',
    '#5FFF50',
    '#0BFF00',
    '#5FFF50',
    '#5FFF50',
    '#5FFF50',
  },
}

function M.get()
  return {
    background = M.terminal_black,
    foreground = M.phosphor_bright,
    black = M.phosphor_dark,
    accent = M.phosphor_bright,
    glow = M.phosphor_glow,
    error = M.alert_red,
    cursor = M.phosphor_bright,
    terminal = M.terminal,
    ui = {
      bg = M.terminal_black,
      fg = M.phosphor_bright,
      dim = M.phosphor_dark,
      glow = M.phosphor_glow,
      error = M.alert_red,
      line = M.phosphor_dark,
      selection = M.phosphor_dark,
      float = M.terminal_black,
      border = M.phosphor_dark,
    },
  }
end

return M
