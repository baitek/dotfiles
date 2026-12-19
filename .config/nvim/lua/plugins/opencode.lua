return {
  {
    'nickjvandyke/opencode.nvim',
    branch = 'v2',
    config = function()
      vim.g.opencode_opts = {}

      vim.keymap.set({ 'n', 'x' }, '<leader>l', function()
        local operator = require('opencode').operator()
        return vim.fn.mode() == 'n' and operator .. '_' or operator
      end, { desc = 'Mention line or range to OpenCode', expr = true })
    end,
  },
}
