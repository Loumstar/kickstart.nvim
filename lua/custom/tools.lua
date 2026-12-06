-- Helpers for finding project-local tools (a project's .venv or node_modules)
-- before falling back to the Mason-installed ones.

local M = {}

-- A Python project is the nearest folder above the file containing one of these.
M.python_root_markers = { 'pyproject.toml', '.venv', '.git' }

---@param buf integer
---@return string|nil
function M.python_root(buf) return vim.fs.root(buf, M.python_root_markers) end

-- Path to `<root>/.venv/bin/<name>` if it exists and is executable.
---@param root string|nil
---@param name string
---@return string|nil
function M.venv_bin(root, name)
  if not root then return nil end
  local path = root .. '/.venv/bin/' .. name
  if vim.fn.executable(path) == 1 then return path end
  return nil
end

-- Nearest `node_modules/.bin/<name>` above the buffer's file.
-- Returns the executable and the folder that contains node_modules.
---@param buf integer
---@param name string
---@return string|nil, string|nil
function M.node_bin(buf, name)
  local file = vim.api.nvim_buf_get_name(buf)
  if file == '' then return nil, nil end
  for dir in vim.fs.parents(file) do
    local path = dir .. '/node_modules/.bin/' .. name
    if vim.fn.executable(path) == 1 then return path, dir end
  end
  return nil, nil
end

return M
