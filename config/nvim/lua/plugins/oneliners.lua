return {
    { 'tpope/vim-fugitive' },
    {
        'brenoprata10/nvim-highlight-colors',
        config = function()
            require('nvim-highlight-colors').setup({})
        end
    },
    {
        "echasnovski/mini.nvim",
        version = false,
        config = function()
            require("mini.icons").setup()
        end,
    },
}
