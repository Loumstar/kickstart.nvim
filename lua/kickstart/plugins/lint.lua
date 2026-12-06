-- Linting

vim.pack.add { 'https://github.com/mfussenegger/nvim-lint' }

local lint = require 'lint'
local tools = require 'custom.tools'

-- Python and JS/TS linters are chosen per project in the autocommand below,
-- so nothing is registered by filetype here.
lint.linters_by_ft = {}

local js_filetypes = {
  javascript = true,
  javascriptreact = true,
  typescript = true,
  typescriptreact = true,
}

-- Run a linter only if the project has its own copy of it.
--  - mypy: <project root>/.venv/bin/mypy (root = nearest pyproject.toml, .venv or .git)
--  - eslint: nearest node_modules/.bin/eslint
local function lint_buffer(buf)
  local filetype = vim.bo[buf].filetype
  if filetype == 'python' then
    local root = tools.python_root(buf)
    local mypy = tools.venv_bin(root, 'mypy')
    if mypy then
      lint.linters.mypy.cmd = mypy
      lint.try_lint('mypy', { cwd = root })
    end
  elseif js_filetypes[filetype] then
    local eslint, dir = tools.node_bin(buf, 'eslint')
    if eslint then
      lint.linters.eslint.cmd = eslint
      lint.try_lint('eslint', { cwd = dir })
    end
  else
    lint.try_lint()
  end
end

-- Create autocommand which carries out the actual linting
-- on the specified events.
local lint_augroup = vim.api.nvim_create_augroup('lint', { clear = true })
vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
  group = lint_augroup,
  callback = function(args)
    -- Only run the linter in buffers that you can modify in order to
    -- avoid superfluous noise, notably within the handy LSP pop-ups that
    -- describe the hovered symbol using Markdown.
    if vim.bo[args.buf].modifiable then lint_buffer(args.buf) end
  end,
})
