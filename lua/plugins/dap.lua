return {
  -- Core DAP
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",       -- Optional UI
      "mfussenegger/nvim-dap-python", -- If you also debug Python
      "theHamsta/nvim-dap-virtual-text",
      "nvim-neotest/nvim-nio"
    },
  },

  -- Java Debug Adapter setup
  {
    "mfussenegger/nvim-jdtls",  -- Java LSP + DAP
    dependencies = {
      "mfussenegger/nvim-dap",
    },
  },
}
