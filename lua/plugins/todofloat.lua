return {
  "vimichael/floatingtodo.nvim",
  config = function()
    require("floatingtodo").setup({
      target_file = "~/notes/cms-notes.md",
      border = "single" -- single, rounded, etc.
    })
    vim.keymap.set("n", "<leader>Td", "<Cmd>Td<CR>", { silent = true, expr = true })
  end
}
