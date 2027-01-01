-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt

opt.wrap = true -- Enable line wrapping

-- helm-ls.nvim treats any YAML under a `templates/` path as Helm, including
-- .github/ and Compose files of repositories cloned into ~/git/templates/
local compose = { "yaml.docker-compose", { priority = 10 } }
vim.filetype.add({
  pattern = {
    [".*/%.github/.*%.ya?ml"] = { "yaml", { priority = 10 } },
    -- compose.yaml, compose.override.yaml, compose-dev.yml, docker-compose.prod.yml, ...
    [".*/compose%.ya?ml"] = compose,
    [".*/compose[.-][^/]*%.ya?ml"] = compose,
    [".*/docker%-compose[^/]*%.ya?ml"] = compose,
  },
})
