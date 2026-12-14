return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    options = {
      theme = "auto", -- follow the colorscheme: onedark on macOS, the system theme on Omarchy
      component_separators = "│",
      section_separators = "",
    },
  },
}
