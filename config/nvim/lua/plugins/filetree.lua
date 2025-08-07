-- lua/plugins/filetree.lua
return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    lazy = false,
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons", -- for icons
        "MunifTanjim/nui.nvim",
    },
    config = function()
        require("neo-tree").setup({
            filesystem = {
                filtered_items = {
                    visible = true,
                    hide_dotfiles = false,
                    hide_gitignored = true,
                },
                follow_current_file = {
                    enabled = true,
                },
                hijack_netrw_behavior = "open_default",
                window = {
                    mappings = {
                        ["<space>"] = "none",
                        ["L"] = "set_root", -- make directory the root
                        ["H"] = "navigate_up", -- go up one directory
                        ["l"] = "open", -- open file or expand folder
                        ["h"] = "close_node", -- collapse folder
                    },
                },
            },
        })

        vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Toggle file tree" })
    end,
}
