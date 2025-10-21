return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local telescope = require("telescope")
      telescope.setup{
        defaults = {
          file_ignore_patterns = {"node_modules", ".git/", "bin/", "obj/"},
        },
      }
      local opts = { noremap = true, silent = true }
      vim.api.nvim_set_keymap('n', '<leader>ff', ':Telescope find_files<CR>', opts)
      vim.api.nvim_set_keymap('n', '<leader>fg', ':Telescope live_grep<CR>', opts)
      vim.api.nvim_set_keymap('n', '<leader>fb', ':Telescope buffers<CR>', opts)
      vim.api.nvim_set_keymap('n', '<leader>fh', ':Telescope help_tags<CR>', opts)
    end
  }
}
