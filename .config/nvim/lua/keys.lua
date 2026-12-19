vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

vim.keymap.set('n', '<leader>ud', function()
  local enabled = not vim.diagnostic.is_enabled()
  vim.diagnostic.enable(enabled)
  vim.notify(('Diagnostics %s'):format(enabled and 'enabled' or 'disabled'))
end, { desc = 'Toggle diagnostics' })

-- quickfix list
vim.keymap.set('n', '<leader>qq', function()
  local qf_win = vim.fn.getqflist({ winid = 0 }).winid
  if qf_win ~= 0 and vim.api.nvim_win_is_valid(qf_win) then
    vim.cmd('cclose')
  else
    vim.cmd('copen')
  end
end, { desc = 'Toggle quickfix list' })

-- move selection
vim.keymap.set("x", "<S-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
vim.keymap.set("x", "<S-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })

-- pasting over a selection no longer clobbers your clipboard
vim.keymap.set({ 'x' }, 'p', function()
  local reg = vim.v.register
  local value = vim.fn.getreg(reg)
  local regtype = vim.fn.getregtype(reg)
  vim.cmd('normal! "' .. reg .. 'p')
  vim.fn.setreg(reg, value, regtype)
  if vim.o.clipboard:match('unnamedplus') and reg == '"' then
    vim.fn.setreg('+', value, regtype)
  end
end, { desc = 'Paste over selection without clobbering the register' })
