-- UI plugins

return {
    {
        "ellisonleao/gruvbox.nvim",
        priority = 900,
        config = function()
            vim.o.background = "dark"
            vim.cmd([[colorscheme gruvbox]])
        end
    },
    { -- greeter
        "goolord/alpha-nvim",
        opts = require("config.dashboard").opts
    },
    { -- map icons to nerd fonts
        "nvim-tree/nvim-web-devicons",
        lazy = true,
        opts = { default = true }
    },
    { -- scrollbar
        "dstein64/nvim-scrollview",
        lazy = true,
        opts = require("config.scrollview").opts,
        event = { "BufRead" }
    },
    { -- hover plugin framework; provides visual help and context
        "lewis6991/hover.nvim",
        lazy = true,
        opts = require("config.hover").opts,
        keys = require("config.hover").keys,
        event = { "BufRead" }
    },
    { -- provides rainbow-colored delimiters to make it easier to see which pairs belong together
        "HiPhish/rainbow-delimiters.nvim",
        lazy = true,
        event = { "BufRead" }
    },
    { -- very epic statusline
        "nvim-lualine/lualine.nvim",
        lazy = true,
        event = "VeryLazy",
        opts = require("config.lualine").opts,
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        }
    },
    { -- show indentations guides
        "lukas-reineke/indent-blankline.nvim",
        priority = 1000,
        main = "ibl",
        lazy = true,
        config = require("config.indent").config,
        -- opts = require("config.indent").opts,
        event = { "BufRead" },
        dependencies = {
            "HiPhish/rainbow-delimiters.nvim"
        }
    },
    { -- pretty list for diagnostics, quickfixes, etc
        "folke/trouble.nvim",
        lazy = true,
        opts = {},
        keys = {
            { "<leader>xQ", "<cmd>Trouble qflist toggle<CR>" }
        },
        cmd = "Trouble"
    },
    { -- generic UI selector for telescope.nvim
        "nvim-telescope/telescope-ui-select.nvim",
        lazy = true,
        opts = {}
    },
    { -- fuzzy finder over lists
        "nvim-telescope/telescope.nvim",
        tag = "v0.2.1",
        lazy = false,
        cmd = "Telescope",
        config = require("config.telescope").config,
        dependencies = {
            "nvim-telescope/telescope-ui-select.nvim",
            "nvim-lua/plenary.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" }
        }
    },
    { -- tabpage interface for cycling thru git diffs
        "dlyongemallo/diffview-plus.nvim",
        config = require("config.diffview").config,
        lazy = true,
        cmd = "DiffviewOpen",
        keys = require("config.diffview").keys,
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons"
        }
    },
    { -- show available keymaps while typing
        "folke/which-key.nvim",
        event = "VeryLazy",
        init = require("config.whichkey").init,
        config = true,
        lazy = true
    },
    { -- pretty notification manager
        "rcarriga/nvim-notify",
        lazy = true,
        event = { "BufRead" },
        config = require("config.notify").config
    },
    { -- show colors (hex, rgb(), rgba(), etc) in the terminal
        "NvChad/nvim-colorizer.lua",
        lazy = true,
        event = { "BufRead" },
        opts = {}
    },
    { -- top winbar to show LSP context
        -- TODO: find actively-maintained replacement
        "utilyre/barbecue.nvim",
        lazy = true,
        opts = {
            attach_navic = false
        },
        event = { "LspAttach" },
        dependencies = {
            "SmiteshP/nvim-navic"
        }
    },
    { -- markdown renderer
        "MeanderingProgrammer/render-markdown.nvim",
        lazy = true,
        opts = {
            completions = {
                lsp = {
                    enabled = true,
                }
            }
        },
        event = { "BufRead" },
        dependencies = {
            -- "nvim-treesitter/nvim-treesitter",
            "nvim-tree/nvim-web-devicons"
        }
    },
}
