return {
  "folke/snacks.nvim",
  lazy = false, -- replaces vim.ui.* for every other plugin, so load it first
  priority = 900, -- after the colorscheme (1000)
  opts = {
    input = { enabled = true }, -- vim.ui.input (LSP rename, nvim-tree prompts)
    picker = { enabled = true }, -- vim.ui.select (code actions); Telescope stays the file picker
  },
}
