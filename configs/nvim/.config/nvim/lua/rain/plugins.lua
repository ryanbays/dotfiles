local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    vim.fn.system({
        'git',
        'clone',
        '--filter=blob:none',
        'https://github.com/folke/lazy.nvim.git',
        '--branch=stable',
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

local plugins = {
    -- themes
    {
        "AlphaTechnolog/pywal.nvim",
        as = "pywal"
    },
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000
    },
    "folke/tokyonight.nvim",
    "rebelot/kanagawa.nvim",
    "rose-pine/neovim",
    "navarasu/onedark.nvim",
    "xiyaowong/transparent.nvim",
    -- Telescope stuffs
    "andrew-george/telescope-themes",
    {
        "nvim-telescope/telescope-ui-select.nvim"
    },
    {
        "nvim-telescope/telescope-file-browser.nvim",
        dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" }
    },
    -- Crucial plugins
    "rcarriga/nvim-notify",
    "RRethy/vim-illuminate",
    {
        "MeanderingProgrammer/render-markdown.nvim",
        dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" }, -- if you use the mini.nvim suite
        ---@module "render-markdown"
        ---@type render.md.UserConfig
        opts = {},
    },
    "lambdalisue/vim-suda",
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },
    {
        "goolord/alpha-nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },
    "VidocqH/lsp-lens.nvim",

    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate"
    },
    "mbbill/undotree",
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-cmdline",
            {
                "L3MON4D3/LuaSnip",
                build = "make install_jsregexp",
            },
            "saadparwaiz1/cmp_luasnip",
        },
    },
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {},
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
        },
    },
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        init = function()
            vim.o.timeout = true
            vim.o.timeoutlen = 300
        end,
        opts = {
        }
    },
    {
        "lukas-reineke/indent-blankline.nvim",
        config = function()
            require("ibl").setup()
        end,
    },
    "kevinhwang91/nvim-hlslens",
    "nvim-tree/nvim-web-devicons",
    "lewis6991/gitsigns.nvim",


    -- Beautiful beautiful chat GBB
    "github/copilot.vim",
    {
        {
            "CopilotC-Nvim/CopilotChat.nvim",
            dependencies = {
                { "github/copilot.vim" },
                { "nvim-lua/plenary.nvim", branch = "master" }, },
            build = "make tiktoken",
            opts = {
                system_prompt = "COPILOT_INSTRUCTIONS",
                agent = "copilot",
                sticky = { "#buffer", "#files" },
                window = {
                    layout = "float",
                    width = 0.8,
                    height = 0.8,
                },
                question_header = " Query ",
                answer_header = " Answer ",
                error_header = " Error ",
                seperator = " ───────────────────────────────────────────────",

            },
        },
    },
    -- Rarely actually used
    {
        "nosduco/remote-sshfs.nvim",
        dependencies = "nvim-telescope/telescope.nvim",
        opts = {},
    },
    {
        "2kabhishek/nerdy.nvim",
        dependencies = {
            "stevearc/dressing.nvim",
            "nvim-telescope/telescope.nvim",
        },
        cmd = "Nerdy",
    },
    {
        "rmagatti/goto-preview",
        event = "BufEnter",
        config = true,
    },
    {
        "Zeioth/compiler.nvim",
        cmd = { "CompilerOpen", "CompilerToggleResults", "CompilerRedo" },
        dependencies = { "stevearc/overseer.nvim", "nvim-telescope/telescope.nvim" },
        opts = {},
    },
    {
        "stevearc/overseer.nvim",
        cmd = { "CompilerOpen", "CompilerToggleResults", "CompilerRedo" },
        opts = {
            task_list = {
                direction = "bottom",
                min_height = 25,
                max_height = 25,
                default_detail = 1
            },
        },
    },
    {
        "MagicDuck/grug-far.nvim",
        config = function()
            require("grug-far").setup({
            });
        end
    },
    "tpope/vim-fugitive",
    {
        "folke/todo-comments.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = {},
    },

}

local opt = {}

require("lazy").setup(plugins, opt)
