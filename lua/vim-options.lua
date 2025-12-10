vim.cmd([[autocmd! BufReadPost *]])

vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.number = true
vim.opt.wrap = false
vim.opt.cursorline = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2

vim.opt.swapfile = false

-- -- Navigate vim panes better
-- vim.keymap.set('n', '<c-k>', ':wincmd k<CR>')
-- vim.keymap.set('n', '<c-j>', ':wincmd j<CR>')
-- vim.keymap.set('n', '<c-h>', ':wincmd h<CR>')
-- vim.keymap.set('n', '<c-l>', ':wincmd l<CR>')

vim.keymap.set('n', '<leader>h', ':nohlsearch<CR>')
vim.wo.number = true

-- Resize splits with Ctrl + arrow keys
vim.keymap.set("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

vim.keymap.set('n', '<C-k>', vim.diagnostic.open_float, { desc = "Show diagnostics" })
-- -- Balance all windows
-- vim.keymap.set("n", "<leader>=", "<C-w>=", { desc = "Balance window sizes" })
-- 
-- -- Maximize current window
-- vim.keymap.set("n", "<leader>m", ":resize | vertical resize<CR>", { desc = "Maximize window" })
