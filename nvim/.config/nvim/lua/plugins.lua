require("lazy").setup({
    -- Colorscheme
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = {
            style = "night",
            transparent = true,
            terminal_colors = true,
            styles = {
                sidebars = "transparent",
                floats = "transparent",
            },
            on_colors = function(colors)
                colors.bg = "#0a0e14"
                colors.bg_dark = "#060a10"
                colors.green = "#39ff14"
                colors.cyan = "#00e5ff"
                colors.teal = "#00ffcc"
                colors.red = "#ff003c"
            end,
        },
        config = function(_, opts)
            require("tokyonight").setup(opts)
            vim.cmd.colorscheme("tokyonight")
        end,
    },

    -- File explorer
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        },
    },

    -- Fuzzy finder
    {
        "nvim-telescope/telescope.nvim",
        tag = "0.1.8",
        dependencies = { "nvim-lua/plenary.nvim" },
    },

    -- Statusline
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = {
                theme = "tokyonight",
                component_separators = { left = "", right = "" },
                section_separators = { left = "", right = "" },
            },
        },
    },

    -- Treesitter
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter.configs").setup({
                ensure_installed = {
                    "lua", "vim", "vimdoc", "bash", "javascript",
                    "typescript", "python", "rust", "go", "json",
                    "toml", "yaml", "html", "css", "markdown",
                },
                highlight = { enable = true },
                indent = { enable = true },
            })
        end,
    },

    -- Git signs
    { "lewis6991/gitsigns.nvim", opts = {} },

    -- Indent guides
    { "lukas-reineke/indent-blankline.nvim", main = "ibl", opts = {} },

    -- Autopairs
    { "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },

    -- Comments
    { "numToStr/Comment.nvim", opts = {} },

    -- Which-key
    { "folke/which-key.nvim", event = "VeryLazy", opts = {} },
})
