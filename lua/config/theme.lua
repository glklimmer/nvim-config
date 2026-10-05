---Keeps the colorscheme in step with the OS light/dark mode, matching Alacritty and tmux.
---The mode is read from `theme-sync` at startup; the `theme-sync` service then calls
---`apply` over each running instance's RPC socket whenever the OS mode changes.
local M = {}

local colorschemes = {
  dark = "tokyonight-storm",
  light = "catppuccin-latte",
}

---Falls back to dark when `theme-sync` is not installed.
---@return "dark"|"light"
function M.system_mode()
  if vim.fn.executable("theme-sync") == 0 then
    return "dark"
  end
  vim.fn.system({ "theme-sync", "is-dark" })
  return vim.v.shell_error == 0 and "dark" or "light"
end

---Switches to the colorscheme for `mode`; a no-op when it is already active.
---@param mode? "dark"|"light" defaults to the current OS mode
function M.apply(mode)
  mode = mode or M.system_mode()
  local colorscheme = colorschemes[mode]
  if vim.g.colors_name == colorscheme then
    return
  end
  vim.o.background = mode
  vim.cmd.colorscheme(colorscheme)
end

return M
