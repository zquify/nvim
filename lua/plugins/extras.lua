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
        opts = {},
    },

    -- Highlight word under cursor
    {
        "RRethy/vim-illuminate",
        event = { "BufReadPost", "BufNewFile" },
    },

    -- Milli
    {
        "Amansingh-afk/milli.nvim",
        opts = {},
    },

    -- Rainbow delimiters
    {
        "HiPhish/rainbow-delimiters.nvim",
        event = { "BufReadPost", "BufNewFile" },
        config = function()
            require("rainbow-delimiters.setup").setup({})
        end,
    },

    -- Indentation Blankline
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        ---@module "ibl"
        ---@type ibl.config
        opts = {},
    }

}
