return {
  "alexpasmantier/tv.nvim",
  config = function()
    require("tv").setup({
      global_keybindings = {
        channels = "<leader>tv", -- channel selector
      },
      quickfix = {
        auto_open = true, -- auto-open quickfix window
      },
      window = {
        width = 0.8, -- 80% of editor
        height = 0.8,
        border = "rounded", -- none|single|double|rounded|solid|shadow
        title = " tv ",
      },
      -- <CR> opens and <C-q> sends to quickfix by default in both channels
      channels = {
        files = {
          keybinding = "<C-p>",
          args = { "--preview-size", "70" },
        },
        text = {
          keybinding = "<leader><leader>",
          args = { "--preview-size", "70" },
        },
      },
    })
  end,
}
