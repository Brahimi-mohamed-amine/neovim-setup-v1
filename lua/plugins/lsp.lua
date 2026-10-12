return {
  -- Mason
  {
    "mason-org/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },

  -- Mason + LSP integration
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = { "mason.nvim" },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "lua_ls",
          "phpactor",
          "intelephense",
          "cssls",
          "pyright",
          "html",
          "ts_ls",
          exclude = { "alex", "efm", "stimulus_ls" },
        },
        automatic_enable = true,
      })
    end,
  },

  -- LSP configs
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "saghen/blink.cmp",
      "folke/lazydev.nvim",
      "folke/neoconf.nvim",
    },
    config = function()
      require("neoconf").setup({})

      local opts = { silent = true, noremap = true }
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
      vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
      vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)

      -- Dart / Flutter LSP (modern Neovim 0.11+)
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "dart",
        callback = function()
          local clients = vim.lsp.get_clients({ bufnr = 0 })
          for _, client in pairs(clients) do
            if client.name == "dartls" then
              return
            end
          end

          vim.lsp.start({
            name = "dartls",
            cmd = { "dart", "language-server", "--protocol=lsp" },
            root_dir = vim.fs.dirname(vim.fs.find({ "pubspec.yaml", ".git" }, { upward = true })[1]),
            filetypes = { "dart" },
          })
        end,
      })
    end,
  },
}
