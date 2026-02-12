vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  { import = "plugins" },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

require "options"
require "autocmds"

vim.schedule(function()
  require "mappings"
end)

-- os.execute("python ~/.config/nvim/pywal/chadwal.py &> /dev/null &")
-- only reload dashboard after a small delay

-- Run chadwal in background
os.execute("python ~/.config/nvim/pywal/chadwal.py &> /dev/null &")

-- Reload NvChad safely when SIGUSR1 is received
local timer
local autocmd = vim.api.nvim_create_autocmd
autocmd("Signal", {
  pattern = "SIGUSR1",
  callback = function()
    -- debounce to prevent multiple fast reloads
    if timer then timer:stop() timer:close() end
    timer = vim.loop.new_timer()
    timer:start(300, 0, vim.schedule_wrap(function()
      require('nvchad.utils').reload()
    end))
  end
})


