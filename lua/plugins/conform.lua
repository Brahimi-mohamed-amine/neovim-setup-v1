return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },

  opts = {
    format_on_save = {
      timeout_ms = 3000,
      lsp_format = "fallback",
    },

    formatters_by_ft = {
      lua = { "stylua" },
      php = { "pint", "duster" },
      blade = { "blade_formatter" },

      python = { "ruff" },
      xml = { "xmlformatter" },
      javascript = { "prettier" },
      typescript = { "prettier" },
      javascriptreact = { "prettier" },
      typescriptreact = { "prettier" },
      css = { "prettier" },
      html = { "prettier" },
      json = { "prettier" },
      yaml = { "prettier" },
      markdown = { "prettier" },

      sh = { "shfmt" },
    },

    formatters = {
      pint = {
        command = "vendor/bin/pint",
        args = { "$FILENAME" },
        stdin = false,
      },

      blade_formatter = {
        command = "blade-formatter",
        args = { "--write", "$FILENAME" },
        stdin = false,
      },
    },
  },
}
