return {
    -- TODO comments
    {
        "folke/todo-comments.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
        opts = {},
    },

    -- Smear cursor animation
    {
        "sphamba/smear-cursor.nvim",
        opts = {
            -- Default is 0.6
            stiffness = 0.9,

            -- Default is 0.45
            trailing_stiffness = 0.35,

            -- Default is 0.85
            damping = 0.95,

            trailing_stiffness_insert_mode = 0.3,
            distance_stop_animating = 0.1,
        },
    },

    -- Highlight word under cursor
    {
        "RRethy/vim-illuminate",
        event = { "BufReadPost", "BufNewFile" },
    },

    -- Milli
    {
        "amansingh-afk/milli.nvim",
        opts = {},
    },

    -- Rainbow delimiters
    {
        "HiPhish/rainbow-delimiters.nvim",
        main = "rainbow-delimiters",
        config = function()
            require("rainbow-delimiters.setup").setup({
                strategy = {
                    [""] = "rainbow-delimiters.strategy.global",
                },
                highlight = {
                    "RainbowDelimiterRed",
                    "RainbowDelimiterYellow",
                    "RainbowDelimiterBlue",
                    "RainbowDelimiterOrange",
                    "RainbowDelimiterGreen",
                    "RainbowDelimiterViolet",
                    "RainbowDelimiterCyan",
                },
            })
        end,
    },

    -- Indentation Blankline
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        ---@module "ibl"
        ---@type ibl.config
        opts = {},
    },
}
