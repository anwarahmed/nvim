return {
  "folke/snacks.nvim",
  lazy = false, -- replaces vim.ui.* for every other plugin, so load it first
  priority = 900, -- after the colorscheme (1000)
  opts = {
    input = { enabled = true }, -- vim.ui.input (LSP rename, nvim-tree prompts)
    picker = { enabled = true }, -- vim.ui.select (code actions); Telescope stays the file picker
  },
  keys = {
    {
      "<leader>lg",
      function()
        -- configure = false: keep lazygit's own config and colours
        Snacks.lazygit({ configure = false })
      end,
      desc = "Open lazy git",
    },
  },
}
