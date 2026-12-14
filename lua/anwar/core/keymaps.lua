-- set leader key to space
vim.g.mapleader = " "

local keymap = vim.keymap -- for conciseness

---------------------
-- General Keymaps -------------------

-- use jk to exit insert mode
keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })

-- clear search highlights
keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })

-- delete single character without copying into register
-- keymap.set("n", "x", '"_x')

-- increment/decrement numbers
keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" }) -- increment
keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement number" }) -- decrement

-- window management
keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" }) -- split window vertically
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" }) -- split window horizontally
keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" }) -- make split windows equal width & height
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" }) -- close current split window

-- zoom the current split, and put the previous sizes back on the second press
keymap.set("n", "<leader>sm", function()
  local zoom = vim.t.zoom
  if zoom then
    vim.t.zoom = nil
    -- the saved sizes only fit the layout they came from
    vim.cmd(vim.fn.winnr("$") == zoom.count and zoom.restore or "wincmd =")
  elseif vim.fn.winnr("$") > 1 then
    vim.t.zoom = { count = vim.fn.winnr("$"), restore = vim.fn.winrestcmd() }
    vim.cmd("wincmd | | wincmd _")
  end
end, { desc = "Maximize/minimize a split" })

keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" }) -- open new tab
keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" }) -- close current tab
keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" }) --  go to next tab
keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" }) --  go to previous tab
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" }) --  move current buffer to new tab

keymap.set("n", "<leader>th", "<cmd>tabm -<CR>", { desc = "Move tab left" }) -- move current tab to the left
keymap.set("n", "<leader>tl", "<cmd>tabm +<CR>", { desc = "Move tab right" }) -- move current tab to the right
keymap.set("n", "<leader>t0", "<cmd>tabm 0<CR>", { desc = "Move tab to first" }) -- move current tab to the first
keymap.set("n", "<leader>t$", "<cmd>tabm $<CR>", { desc = "Move tab to last" }) -- move current tab to the last
