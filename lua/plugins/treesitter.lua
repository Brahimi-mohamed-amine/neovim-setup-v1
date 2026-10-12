return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      -- 1. Install parsers programmatically
      require("nvim-treesitter").install({
        "lua", "javascript", "html", "css", "php", "python", "xml", "blade", "markdown"
      })
      -- 2. Enable Highlighting, Folds, and Indentation natively
      vim.api.nvim_create_autocmd("FileType", {
        -- group = vim.api.nvim_create_augroup("TreesitterFeatures", { clear = true }),
        pattern = "*",
        callback = function()
          pcall(vim.treesitter.start)
          -- vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
          -- vim.wo[0][0].foldmethod = "expr"
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
      vim.keymap.set("n", "<Leader>t", ":InspectTree<CR>", {})
    end,
  },
}
