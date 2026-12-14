return {
  "mikavilpas/yazi.nvim",
  event = "VeryLazy",
  dependencies = {
    -- check the installation instructions at
    -- https://github.com/folke/snacks.nvim
    "folke/snacks.nvim",
    { "MagicDuck/grug-far.nvim", lazy = true }, -- search and replace, <c-g> inside yazi
  },
  keys = {
    -- 👇 in this section, choose your own keymappings!
    {
      "<leader>y",
      mode = { "n", "v" },
      "<cmd>Yazi<cr>",
      desc = "Open yazi at the current file",
    },
    {
      -- Open in the current working directory
      "<leader>cw",
      "<cmd>Yazi cwd<cr>",
      desc = "Open the file manager in nvim's working directory",
    },
    {
      "<c-up>",
      "<cmd>Yazi toggle<cr>",
      desc = "Resume the last yazi session",
    },
  },
  -- Only list settings that differ from the defaults. A pasted copy of the
  -- README's defaults used to live here, and its empty placeholder functions
  -- replaced the real ones, disabling grep, replace and multi-file open.
  ---@type YaziConfig | {}
  opts = {
    yazi_floating_window_border = "rounded",
    -- The default "*" is the middle-click selection on Wayland, not the
    -- clipboard. "+" is the system clipboard on both macOS and Linux.
    clipboard_register = "+",
  },
}
