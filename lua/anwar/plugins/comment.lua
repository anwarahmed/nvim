return {
  "numToStr/Comment.nvim",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "JoosepAlviste/nvim-ts-context-commentstring",
  },
  config = function()
    -- import comment plugin safely
    local comment = require("Comment")

    require("ts_context_commentstring").setup({ enable_autocmd = false })
    local context = require("ts_context_commentstring")
    local comment_utils = require("Comment.utils")

    -- Picks the comment style for the cursor position (e.g. JSX inside tsx).
    -- Based on ts_context_commentstring's own create_pre_hook(), which puts JSX
    -- braces in two places where they are a syntax error: a block comment on an
    -- attribute, and a spread attribute such as {...props}.
    local function pre_hook(ctx)
      local linewise = ctx.ctype == comment_utils.ctype.linewise
      local visual = ctx.cmotion == comment_utils.cmotion.v or ctx.cmotion == comment_utils.cmotion.V

      -- Look at the first character being commented, not the indentation before
      -- it: the indentation belongs to the surrounding element.
      local row = (linewise and not visual) and vim.fn.line(".") or ctx.range.srow
      local col = math.max(vim.fn.match(vim.fn.getline(row), "\\S"), 0)
      if not linewise then
        col = math.max(col, ctx.range.scol)
      end

      local ok, node = pcall(vim.treesitter.get_node, { pos = { row - 1, col } })
      if ok and node and node:type() == "jsx_expression" then
        local parent = node:parent()
        local parent_type = parent and parent:type()
        if parent_type == "jsx_opening_element" or parent_type == "jsx_self_closing_element" then
          return linewise and "// %s" or "/* %s */"
        end
      end

      return context.calculate_commentstring({
        key = linewise and "__default" or "__multiline",
        location = { row - 1, col },
      })
    end

    -- enable comment
    comment.setup({
      ---Add a space b/w comment and the line
      padding = true,
      ---Whether the cursor should stay at its position
      sticky = true,
      ---Lines to be ignored while (un)comment
      ignore = nil,
      ---LHS of toggle mappings in NORMAL mode
      toggler = {
        ---Line-comment toggle keymap
        line = "gcc",
        ---Block-comment toggle keymap
        block = "gbc",
      },
      ---LHS of operator-pending mappings in NORMAL and VISUAL mode
      opleader = {
        ---Line-comment keymap
        line = "gc",
        ---Block-comment keymap
        block = "gb",
      },
      ---LHS of extra mappings
      extra = {
        ---Add comment on the line above
        above = "gcO",
        ---Add comment on the line below
        below = "gco",
        ---Add comment at the end of line
        eol = "gcA",
      },
      ---Enable keybindings
      ---NOTE: If given `false` then the plugin won't create any mappings
      mappings = {
        ---Operator-pending mapping; `gcc` `gbc` `gc[count]{motion}` `gb[count]{motion}`
        basic = true,
        ---Extra mapping; `gco`, `gcO`, `gcA`
        extra = true,
      },
      ---Function to call before (un)comment
      pre_hook = pre_hook,
      ---Function to call after (un)comment
      post_hook = nil,
    })
  end,
}
