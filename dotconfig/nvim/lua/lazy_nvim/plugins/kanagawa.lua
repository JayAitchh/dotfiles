return {
    "rebelot/kanagawa.nvim",
    lazy = false,
    priority = 999,
    opts = {
        transparent = true,
        colors = {
            theme = {
                dragon = { ui = { bg_gutter = "none" } },
            },
        },
    },
    config = function(_, opts)
        require("kanagawa").setup(opts)
        vim.cmd.colorscheme("kanagawa-dragon")
    end,
}
