return {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
        local toggleterm = require("toggleterm")

        toggleterm.setup({
            open_mapping = [[<C-\>]],
            shade_terminals = true,
            start_in_insert = true,
            insert_mappings = true,
            terminal_mappings = true,
            direction = "float", -- Default is float now
            close_on_exit = true,
            shell = vim.o.shell,
        })

        local Terminal = require("toggleterm.terminal").Terminal

        -- Floating terminal instance
        local float_term = Terminal:new({
            direction = "float",
            hidden = true,
            float_opts = {
                border = "curved",
            },
            on_open = function()
                vim.cmd("startinsert")
            end,
        })

        -- Keymap to toggle floating terminal
        vim.keymap.set("n", "<leader>tf", function()
            float_term:toggle()
        end, { desc = "Toggle Floating Terminal" })

        -- Terminal mode escape bindings
        vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { noremap = true, silent = true })
        vim.keymap.set("t", "jj", [[<C-\><C-n>]], { noremap = true, silent = true })
    end,
}
