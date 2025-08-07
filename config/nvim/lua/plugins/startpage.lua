-- lua/plugins/startpage.lua
return {
    "goolord/alpha-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        local alpha = require("alpha")
        local dashboard = require("alpha.themes.dashboard")

        -- ASCII Header
        dashboard.section.header.val = {
            [[   ██████╗ ██████╗ ███╗   ███╗██╗ ██████╗]],
            [[  ██╔════╝██╔═══██╗████╗ ████║██║██╔════╝]],
            [[  ██║     ██║   ██║██╔████╔██║██║██║     ]],
            [[  ██║     ██║   ██║██║╚██╔╝██║██║██║     ]],
            [[  ╚██████╗╚██████╔╝██║ ╚═╝ ██║██║╚██████╗]],
            [[   ╚═════╝ ╚═════╝ ╚═╝     ╚═╝╚═╝ ╚═════╝]],
            [[         🚀 Welcome to Neovim 🚀        ]],
        }

        -- Buttons
        dashboard.section.buttons.val = {
            dashboard.button("n", "  New file", ":ene <BAR> startinsert<CR>"),
            dashboard.button("f", "󰈞  Find file", ":Telescope find_files<CR>"),
            dashboard.button("e", "  Explorer", ":Neotree toggle<CR>"),
            dashboard.button("r", "  Recent files", ":Telescope oldfiles<CR>"),
            dashboard.button("c", "  Edit Config", ":Telescope find_files cwd=~/.config/nvim<CR>"),
            dashboard.button("l", "󰒲  Lazy", ":Lazy<CR>"),
            dashboard.button("q", "  Quit", ":qa<CR>"),
        }


        -- Footer
        dashboard.section.footer.val = "🌀 If ping fails, does the host truly exist?"

        -- Highlight styles
        dashboard.section.header.opts.hl = "Include"
        dashboard.section.buttons.opts.hl = "Keyword"
        dashboard.section.footer.opts.hl = "Type"

        alpha.setup(dashboard.config)
    end,
}
