return {
  "folke/tokyonight.nvim",
  lazy = false,           -- load during startup
  priority = 1000,        -- load before other plugins
  config = function()
    vim.cmd([[colorscheme tokyonight-night]]) -- or "tokyonight-storm", "moon", "day"
  end,
}
