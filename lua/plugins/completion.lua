return {
  "saghen/blink.cmp",
  dependencies = { "rafamadriz/friendly-snippets" },
  version = "*", -- use the latest stable release
  opts = {
    keymap = {
      preset = "default",
      -- Tab/S-Tab cycle through suggestions, Enter accepts
      ["<Tab>"] = { "select_next", "fallback" },
      ["<S-Tab>"] = { "select_prev", "fallback" },
      ["<CR>"] = { "accept", "fallback" },
      ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
      ["<C-e>"] = { "hide" },
    },

    appearance = {
      nerd_font_variant = "mono",
    },

    completion = {
      documentation = { auto_show = true, auto_show_delay_ms = 200 },
      menu = { border = "rounded" },
    },

    -- Sources: LSP, snippets, buffer words, file paths
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },

    signature = { enabled = true },
  },
  opts_extend = { "sources.default" },
}
