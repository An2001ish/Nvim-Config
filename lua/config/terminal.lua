local M = {}

local term_win = nil

function M.toggle()
  if term_win and vim.api.nvim_win_is_valid(term_win) then
    vim.api.nvim_win_hide(term_win)
    term_win = nil
    return
  end

  vim.cmd("botright 12split | terminal")
  term_win = vim.api.nvim_get_current_win()
  vim.cmd("startinsert")
end

return M
