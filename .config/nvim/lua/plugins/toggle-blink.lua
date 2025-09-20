return {
  "saghen/blink.cmp",

  dependencies = {
    { "L3MON4D3/LuaSnip", version = "v2.*" },
  },

  opts = function(_, opts)
    ---------------------------------------------------------------------------
    --  Buffer‑local “completion on/off” flag (default: off)
    ---------------------------------------------------------------------------
    vim.b.completion = vim.b.completion or false

    ---------------------------------------------------------------------------
    --  Toggle helper (adds <leader>uk keymap)
    ---------------------------------------------------------------------------
    Snacks.toggle({
      name = "Completion",
      get = function()
        return vim.b.completion
      end,
      set = function(state)
        vim.b.completion = state
      end,
    }):map("<leader>uk")

    ---------------------------------------------------------------------------
    --  blink.cmp settings
    ---------------------------------------------------------------------------
    opts.snippets = { preset = "luasnip" }

    opts.sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    }

    opts.enabled = function()
      return vim.b.completion
    end

    return opts
  end,
}
