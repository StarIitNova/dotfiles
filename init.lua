vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("core.options")
require("core.colorscheme")

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git", "clone", "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    import = "plugins",
})

require("core.keymaps")

local dap = require("dap")

dap.configurations.java = {
  {
    type = "java",
    request = "launch",
    name = "Debug (Launch) - Current File",
    mainClass = function()
      return vim.fn.input("Main class > ", "", "file")
    end,
    projectName = function()
      return vim.fn.input("Project name > ", "")
    end,
  },
}

require("dapui").setup()

vim.api.nvim_create_user_command("Javad", function()
  require("dapui").toggle()
end, {})

local jdtls = require("jdtls")

dap.adapters.java = function(callback, config)
  -- Ensure jdtls is running
  if not vim.g.jdtls_active then
    print("jdtls is not attached!")
    return
  end
  callback({ type = "server", host = "127.0.0.1", port = jdtls.session_port })
end

local lspconfig = require("lspconfig")
local capabilities = require("cmp_nvim_lsp").default_capabilities()

lspconfig.kotlin_language_server.setup({
    capabilities = capabilities,
    filetypes = { "kotlin", "kt", "kts" },
    cmd = { "kotlin-language-server" },
    root_dir = lspconfig.util.root_pattern("settings.gradle", "settings.gradle.kts", "build.gradle", "build.gradle.kts", ".git"),
    on_attach = function(client, bufnr)
      local opts = { noremap = true, silent = true, buffer = bufnr }
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
      vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
      vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    end,
})

lspconfig.clangd.setup({
  cmd = { "clangd" },
  filetypes = { "c", "cpp", "objc", "objcpp", "cuda", "proto", "h", "hpp", "hh", "hxx" },
  root_dir = lspconfig.util.root_pattern("compile_commands.json", "compile_flags.txt", ".git"),
  capabilities = capabilities,
  on_attach = function(client, bufnr)
    local opts = { buffer = bufnr, noremap = true, silent = true }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
  end,
})

local conform = require("conform")

conform.formatters.ktlint = {
  command = "ktlint",
  args = { "--format", "{file}" },
    stdin = false
}
