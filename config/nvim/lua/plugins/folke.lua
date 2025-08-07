return {
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            win = {
                border = "rounded",
            },
        },
        keys = {
            {
                "<leader>?",
                function()
                    require("which-key").show({ global = false })
                end,
                desc = "Buffer Local Keymaps (which-key)",
            },
        },
        config = function(_, opts)
            local wk = require("which-key")
            wk.setup(opts)

            wk.add({
                -- Group headings
                { "<leader>c",  group = "Code" },
                { "<leader>e",  group = "Toggle file tree" },
                { "<leader>f",  group = "Find" },
                { "<leader>g",  group = "Git" },
                { "<leader>t",  group = "Terminal" },

                -- Optional: real key mappings with descriptions
                { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find File" },
                { "<leader>fg", "<cmd>Telescope live_grep<cr>",  desc = "Grep in files" },
                { "<leader>tt", "<cmd>ToggleTerm<cr>",           desc = "Toggle Terminal" },
                { "<leader>gs", "<cmd>Git<cr>",                  desc = "Git Status" }, -- if using Fugitive

                -- You can also define hidden mappings
                { "<leader>f1", hidden = true },

                -- Multiple modes
                {
                    mode = { "n", "v" },
                    { "<leader>q", "<cmd>q<cr>", desc = "Quit" },
                    { "<leader>w", "<cmd>w<cr>", desc = "Write" },
                },
            })
        end,
    },
}
