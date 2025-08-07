local function enable_opacity()
    local groups = { "Normal", "NormalNC", "FloatBorder", "TelescopeNormal", "TelescopeBorder" }
    for _, group in ipairs(groups) do
        vim.api.nvim_set_hl(0, group, { bg = "none" })
    end
end

return {
    {
        "sainnhe/gruvbox-material",
        config = function()
            vim.cmd.colorscheme "gruvbox-material"
            enable_opacity()
        end,
    },
    {
        "nvim-lualine/lualine.nvim",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        opts = {
            theme = 'gruvbox-material',
        },
    },
}
