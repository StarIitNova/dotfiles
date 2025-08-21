return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("nvim-tree").setup({
      view = { side = "left", width = 30 },
      renderer = { highlight_git = true, icons = { show = { git = true, folder = true, file = true } } },
      actions = { open_file = { quit_on_open = false, resize_window = true } },
    })

    local api = require("nvim-tree.api")

    vim.api.nvim_create_autocmd("VimEnter", {
      callback = function()
        api.tree.open({ focus = false })
      end,
    })
  end
}
