return {
  "williamboman/mason.nvim",
  dependencies = {
    "williamboman/mason-lspconfig.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
  },
  config = function()
    -- import mason
    local mason = require("mason")

    -- import mason-lspconfig
    local mason_lspconfig = require("mason-lspconfig")

    -- import mason-tool-installer
    local mason_tool_installer = require("mason-tool-installer")

    -- enable mason and configure icons
    mason.setup({
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    })

    mason_lspconfig.setup({
      -- Installed servers are enabled automatically. Keep csharp_ls off even on
      -- machines that still have it, or it runs alongside omnisharp.
      automatic_enable = { exclude = { "csharp_ls" } },

      -- list of servers for mason to install
      ensure_installed = {
        -- "csharp_ls",
        "omnisharp",
        "ts_ls",
        "eslint",
        "html",
        "emmet_ls",
        "cssmodules_ls",
        "tailwindcss",
        "lua_ls",
      },
    })

    mason_tool_installer.setup({
      ensure_installed = {
        -- "csharpier", -- c# formatter
        "prettier", -- prettier formatter
        "stylua",   -- lua formatter
      },
    })
  end,
}
