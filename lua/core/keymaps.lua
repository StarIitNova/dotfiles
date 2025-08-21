local km = vim.keymap.set
local opts = { silent = true, noremap = true }

km("n", "<leader>e", ":NvimTreeToggle<CR>", opts)
km("n", "<leader>gg", ":Gitsigns stage_hunk<CR>", opts)
