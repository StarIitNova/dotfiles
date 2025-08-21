return {
  "neovim/nvim-lspconfig",
  config = function()
    local opts = { noremap = true, silent = true }

    vim.opt.clipboard = "unnamedplus"

    vim.keymap.set("n", "d", '"_d', opts)
    vim.keymap.set("n", "x", '"_x', opts)
    vim.keymap.set("n", "c", '"_c', opts)
    vim.keymap.set("n", "D", '"_D', opts)
    vim.keymap.set("n", "C", '"_C', opts)

    vim.keymap.set("v", "d", '"_d', opts)
    vim.keymap.set("v", "x", '"_x', opts)
    vim.keymap.set("v", "c", '"_c', opts)

    vim.keymap.set("v", "p", '"_dP', opts)

    vim.keymap.set({ "n", "v" }, "y", '"+y', opts)
    vim.keymap.set({ "n", "v" }, "Y", '"+Y', opts)
  end
}
