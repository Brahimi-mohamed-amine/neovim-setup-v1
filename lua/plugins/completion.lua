return {
  "saghen/blink.cmp",
  event = { "InsertEnter", "CmdwinEnter" },
  dependencies = {
    "rafamadriz/friendly-snippets",
    "folke/lazydev.nvim",
    "zbirenbaum/copilot.lua",
    "fang2hou/blink-copilot",
  },

  version = "*",

  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    keymap = { preset = "super-tab" },
    appearance = {
      nerd_font_variant = "mono",
    },

    completion = {
      accept = {
        auto_brackets = {
          enabled = true,
        },
      },
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 200,
      },
    },

    sources = {
      default = { "lsp", "buffer", "lazydev", "path", "snippets", "laravel" },

      providers = {
        lazydev = {
          name = "LazyDev",
          module = "lazydev.integrations.blink",
          score_offset = 100,
        },
        laravel = {
          name = "laravel",
          module = "laravel.blink_source",
        },
        buffer = {
          max_items = 50,
        },
      },
    },

    fuzzy = { implementation = "prefer_rust_with_warning" },
  },

  opts_extend = { "sources.default" },
}
