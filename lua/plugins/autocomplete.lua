return {
  { "neovim/nvim-lspconfig" },

  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-cmdline",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      cmp.setup({
        performance = {
          max_view_entries = 20,  -- show only top 20 items
        },
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<CR>"] = cmp.mapping.confirm({ select = true }),

          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),

          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),

        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "buffer" },
          -- { name = "path" },  -- disable path completion if you don’t want it
        }),
      })

      vim.api.nvim_create_autocmd("CursorMovedI", {
        callback = function()
          if luasnip.session and luasnip.session.current_nodes[vim.api.nvim_get_current_buf()] then
            local node = luasnip.session.current_nodes[vim.api.nvim_get_current_buf()]
            local exit_node = node.parent.snippet.insert_nodes[0]
            if not exit_node then return end

            local pos = vim.api.nvim_win_get_cursor(0)
            local row, col = pos[1], pos[2]

            local exit_row, exit_col = exit_node.mark:pos_end()
            if row > exit_row or (row == exit_row and col >= exit_col) then
              luasnip.unlink_current()
            end
          end
        end,
      })

      vim.keymap.set({ "i", "s" }, "<C-e>", function()
        if luasnip.in_snippet() then
          luasnip.unlink_current()
        end
      end, { silent = true })
    end,
  },
}

