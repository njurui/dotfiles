-- leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- $ jump to line end without space
vim.keymap.set("n", "$", "g_", { silent = true })
vim.keymap.set("n", "g_", "$", { silent = true })
vim.keymap.set("x", "$", "g_", { silent = true })
vim.keymap.set("x", "g_", "$", { silent = true })

-- quick save and quit
vim.keymap.set("n", "<leader>w", "<cmd>wa<cr>", { silent = true })
vim.keymap.set("n", "<leader>q", "<cmd>qa<cr>", { silent = true })

-- Enable j,k to move correctly in wrapped text (no number prefix)
vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set("x", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
vim.keymap.set("x", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- magic search (default is :set magic)
-- vim.keymap.set("n", "/", "/\\m", { silent = false })
-- vim.keymap.set("x", "/", "/\\m", { silent = false })

-- Remap <C-d> and <C-u>
vim.keymap.set("n", "<C-d>", "10j", { silent = true })
vim.keymap.set("n", "<C-u>", "10k", { silent = true })

-- better indenting
vim.keymap.set("x", "<", "<gv", { silent = true })
vim.keymap.set("x", ">", ">gv", { silent = true })

-- erase J mapping
vim.keymap.set("n", "J", "", { silent = true })

-- erase u, U mapping in visual
vim.keymap.set("x", "u", "", { silent = true })
vim.keymap.set("x", "U", "", { silent = true })

-- move up and down (cannot use <cmd>...<cr> here)
vim.keymap.set("x", "J", ":m '>+1<cr>gv=gv", { silent = true })
vim.keymap.set("x", "K", ":m '<-2<cr>gv=gv", { silent = true })

-- Keep the source register when pasting over a visual selection
vim.keymap.set("x", "p", "P")

-- erase q mapping
vim.keymap.set("n", "q", "", { silent = true })
vim.keymap.set("x", "q", "", { silent = true })

-- split
vim.keymap.set("n", "s", "", { silent = true })
vim.keymap.set("n", "sv", "<cmd>vsp<cr>", { silent = true })
vim.keymap.set("n", "sh", "<cmd>sp<cr>", { silent = true })
vim.keymap.set("n", "sc", "<C-w>c", { silent = true })
vim.keymap.set("n", "so", "<C-w>o", { silent = true })

-- move pane focus
vim.keymap.set("n", "<C-h>", "<C-w>h", { silent = true })
vim.keymap.set("n", "<C-j>", "<C-w>j", { silent = true })
vim.keymap.set("n", "<C-k>", "<C-w>k", { silent = true })
vim.keymap.set("n", "<C-l>", "<C-w>l", { silent = true })

-- toggle terminal
-- vim.keymap.set("t", "<esc><esc>", "<C-\\><C-n>", { silent = true }) -- defined in snacks.lua
vim.keymap.set("t", "<C-\\>", "<C-\\><C-n><C-w>c", { silent = true })

-- Mark the position before mouse click
vim.keymap.set("n", "<LeftMouse>", "m'<LeftMouse>", { silent = true })
vim.keymap.set("i", "<LeftMouse>", "<C-o>m'<LeftMouse>", { silent = true })

-- terminal navigation
-- vim.keymap.set('t', '<C-h>', '<cmd>wincmd h<cr>', { silent = true })
-- vim.keymap.set('t', '<C-j>', '<cmd>wincmd j<cr>', { silent = true })
-- vim.keymap.set('t', '<C-k>', '<cmd>wincmd k<cr>', { silent = true })
-- vim.keymap.set('t', '<C-l>', '<cmd>wincmd l<cr>', { silent = true }) -- conflict with ctrl-l in terminal

-- open file in terminal
-- vim.keymap.set('n', '<C-LeftMouse>', '<LeftMouse>gF', { silent = true })
-- vim.keymap.set('t', '<C-LeftMouse>', '<LeftMouse>gF', { silent = true })
