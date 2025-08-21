return {
  "lewis6991/gitsigns.nvim",
  config = function()
    require("gitsigns").setup({
      signs = { add = {text="┃"}, change = {text="┃"}, delete = {text="▸"} },
      on_attach = function(bufnr)
        local gs = package.loaded.gitsigns
        local function bufset(...) vim.api.nvim_buf_set_keymap(bufnr, ...) end
        bufset('n', '<leader>gg', '<cmd>lua require"gitsigns".preview_hunk()<CR>', {silent=true})
      end,
    })
  end
}
