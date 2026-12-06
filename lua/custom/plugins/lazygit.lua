-- lazygit in a floating window: repo-wide git (status, staging, commits, branches, push/pull).
-- https://github.com/kdheepak/lazygit.nvim (needs the `lazygit` binary: brew install lazygit)

vim.pack.add { 'https://github.com/kdheepak/lazygit.nvim' }

vim.keymap.set('n', '<leader>gg', '<Cmd>LazyGit<CR>', { desc = 'Lazy[G]it' })
