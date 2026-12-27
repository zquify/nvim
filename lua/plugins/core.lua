return {
    -- Fuzzy finder
    {
        "nvim-telescope/telescope.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            require("telescope").setup({})
        end,
    },

    -- Keybinding helper
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {},
    },

    -- Status line
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("lualine").setup({
                options = {
                    theme = "tokyonight",
                    globalstatus = true,
                    section_separators = { left = "", right = "" },
                    component_separators = { left = "│", right = "│" },
                },

                sections = {
                    lualine_a = { "mode" },
                    lualine_b = { "branch", "diff", "diagnostics" },
                    lualine_c = { { "filename", path = 1 } },
                    lualine_x = { "encoding", "fileformat", "filetype" },
                    lualine_y = { "progress" },
                    lualine_z = { "location" },
                },
            })
        end,
    },

    -- Git change indicators
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = {},
    },

    -- File explorer
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        config = function()
            require("nvim-tree").setup({
                on_attach = function(bufnr)
                    local api = require("nvim-tree.api")

                    api.config.mappings.default_on_attach(bufnr)

                    vim.keymap.set("n", "<C-CR>", function()
                        local node = api.tree.get_node_under_cursor()

                        if node and node.type == "directory" then
                            api.tree.change_root(node.absolute_path)
                        end
                    end, {
                        buffer = bufnr,
                        desc = "Change NvimTree root to directory under cursor",
                    })
                end,
            })
        end,
    },

    -- Snacks + Milli Dashboard
    {
        "folke/snacks.nvim",
        priority = 1000,
        lazy = false,
        dependencies = {
            "amansingh-afk/milli.nvim",
        },

        opts = function()
            local splash = require("milli").load({
                splash = "skulltwo",
            })

            return {
                dashboard = {
                    enabled = true,

                    preset = {
                        header = table.concat(splash.frames[1], "\n"),

                        keys = {
                            {
                                icon = " ",
                                key = "f",
                                desc = "Find File",
                                action = ":Telescope find_files",
                            },
                            {
                                icon = " ",
                                key = "n",
                                desc = "New File",
                                action = ":ene | startinsert",
                            },
                            {
                                icon = " ",
                                key = "g",
                                desc = "Find Text",
                                action = ":Telescope live_grep",
                            },
                            {
                                icon = " ",
                                key = "r",
                                desc = "Recent Files",
                                action = ":Telescope oldfiles",
                            },
                            {
                                icon = "󰒲 ",
                                key = "l",
                                desc = "Lazy",
                                action = ":Lazy",
                            },
                        },
                    },

                    sections = {
                        {
                            section = "header",
                            padding = 1,
                        },
                        {
                            section = "keys",
                            gap = 1,
                            padding = 1,
                        },
                        {
                            icon = " ",
                            title = "Recent Files",
                            section = "recent_files",
                            indent = 2,
                            padding = 1,
                        },
                        {
                            icon = " ",
                            title = "Projects",
                            section = "projects",
                            indent = 2,
                            padding = 1,
                        },
                        {
                            section = "startup",
                        },
                    },
                },
            }
        end,

        config = function(_, opts)
            require("snacks").setup(opts)

            require("milli").snacks({
                splash = "skulltwo",
                loop = true,
            })
        end,
    },

    -- Colorizer
    {
        "catgoose/nvim-colorizer.lua",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            options = {
                parsers = {
                    hex = {
                        default = true,
                        aarrggbb = true,
                    },
                },
            },
        },
    },


    -- Themery
    {
        "zaldih/themery.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("themery").setup({
                themes = {
                    -- Tokyo Night
                    "tokyonight",
                    "tokyonight-night",
                    "tokyonight-storm",
                    "tokyonight-moon",
                    "tokyonight-day",

                    -- Catppuccin
                    "catppuccin",
                    "catppuccin-latte",
                    "catppuccin-frappe",
                    "catppuccin-macchiato",
                    "catppuccin-mocha",

                    -- Kanagawa
                    "kanagawa",
                    "kanagawa-wave",
                    "kanagawa-dragon",
                    "kanagawa-lotus",

                    -- Kanagawa Paper
                    "kanagawa-paper",
                    "kanagawa-paper-ink",
                    "kanagawa-paper-canvas",

                    -- Gruvbox
                    "gruvbox",
                    "gruvbox-material",

                    -- Rose Pine
                    "rose-pine",
                    "rose-pine-main",
                    "rose-pine-moon",
                    "rose-pine-dawn",

                    -- Everforest
                    "everforest",

                    -- Nightfox
                    "nightfox",
                    "dayfox",
                    "dawnfox",
                    "duskfox",
                    "nordfox",
                    "terafox",
                    "carbonfox",

                    -- Oxocarbon
                    "oxocarbon",

                    -- Luna
                    "luna",

                    -- OneDark
                    "onedark",

                    -- Nord
                    "nord",
                    "nordic",

                    -- Dracula
                    "dracula",

                    -- GitHub
                    "github_dark",
                    "github_dark_dimmed",
                    "github_light",
                    "github_light_default",
                    "github_dark_default",
                    "github_dark_high_contrast",

                    -- Solarized
                    "solarized",
                    "solarized-osaka",

                    -- Melange
                    "melange",

                    -- Monokai
                    "monokai",
                    "monokai_pro",
                    "monokai_ristretto",
                    "monokai_soda",

                    -- Material
                    "material",
                    "material-darker",
                    "material-deep-ocean",
                    "material-oceanic",
                    "material-palenight",
                    "material-lighter",

                    -- Moonfly / Nightfly
                    "moonfly",
                    "nightfly",

                    -- Cyberdream
                    "cyberdream",

                    -- Lackluster
                    "lackluster",

                    -- Miasma
                    "miasma",

                    -- Zenbones
                    "zenbones",
                    "zenwritten",

                    -- Poimandres
                    "poimandres",

                    -- Fluoromachine
                    "fluoromachine",

                    -- VSCode
                    "vscode",

                    -- Everblush
                    "everblush",

                    -- Darkplus
                    "darkplus",

                    -- Edge
                    "edge",

                    -- Ayu
                    "ayu",
                    "ayu-dark",
                    "ayu-mirage",
                    "ayu-light",

                    -- Modus
                    "modus",
                    "modus_operandi",
                    "modus_vivendi",

                    -- Sonokai
                    "sonokai",
                },
                livePreview = true,
            })
        end,
    },

    -- Treesitter (Neovim 0.12 API)
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter").setup({})

            vim.api.nvim_create_autocmd("FileType", {
                pattern = {
                    "c", "cpp", "lua", "python", "javascript",
                    "gdscript", "typescript", "bash", "json",
                    "html", "css", "rust", "go", "yaml",
                    "toml", "markdown",
                },
                callback = function(args)
                    pcall(vim.treesitter.start, args.buf)
                end,
            })
        end,
    },
}
