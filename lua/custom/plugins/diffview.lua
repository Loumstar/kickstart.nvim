-- Diffview: every changed file in the repo, with a side-by-side diff of the selected one.
-- https://github.com/sindrets/diffview.nvim

vim.pack.add { 'https://github.com/sindrets/diffview.nvim' }

vim.keymap.set('n', '<leader>gd', function()
  if next(require('diffview.lib').views) == nil then
    vim.cmd 'DiffviewOpen'
  else
    vim.cmd 'DiffviewClose'
  end
end, { desc = 'Git [D]iff view of all changes (toggle)' })
