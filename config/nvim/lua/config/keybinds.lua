vim.g.mapleader = " "
vim.keymap.set("n", "<leader>cd", vim.cmd.Ex)
vim.api.nvim_set_keymap("v", "y", '"+y', { noremap = true, silent = true })
vim.keymap.set("n", "<leader>gb", ":Git blame -w<CR>", { noremap = true, silent = true })
