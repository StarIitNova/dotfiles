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

    vim.keymap.set("n", "dd", '"_dd', opts)
    vim.keymap.set("v", "d", '"_d', opts)
    vim.keymap.set("v", "x", '"+d', opts)
    vim.keymap.set("n", "xx", '"+dd', opts)
    vim.keymap.set("v", "c", '"_c', opts)

    vim.keymap.set("v", "p", '"_dP', opts)

    vim.keymap.set({ "n", "v" }, "y", '"+y', opts)
    vim.keymap.set({ "n", "v" }, "Y", '"+Y', opts)

    vim.keymap.set("n", "<A-Down>", ":m .+1<CR>==", opts)
    vim.keymap.set("n", "<A-Up>", ":m .-2<CR>==", opts)
    vim.keymap.set("i", "<A-Down>", "<Esc>:m .+1<CR>==gi", opts)
    vim.keymap.set("i", "<A-Up>", "<Esc>:m .-2<CR>==gi", opts)
    vim.keymap.set("v", "<A-Down>", ":m '>+1<CR>gv=gv", opts)
    vim.keymap.set("v", "<A-Up>", ":m '<-2<CR>gv=gv", opts)
  end
}
