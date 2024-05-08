return {
	"nvim-lua/popup.nvim", -- An implementation of the Popup API from vim in Neovim
	"nvim-lua/plenary.nvim", -- Useful lua functions used ny lots of plugins
	"numToStr/Comment.nvim", -- Autopairs, integrates with both cmp and treesitter
	"preservim/tagbar",
	"glepnir/dashboard-nvim",
	"rcarriga/nvim-notify",
	"weilbith/nvim-code-action-menu",

	-- {
	--   "nathom/filetype.nvim",
	--   config = function()
	--     require("filetype").setup {
	--       overrides = {
	--         extensions = {
	--           tf = "terraform",
	--           tfvars = "terraform",
	--           tfstate = "json",
	--         },
	--       },
	--     }
	--   end,
	-- }

	"folke/lsp-colors.nvim",
	"ellisonleao/carbon-now.nvim",

	-- cmp plugins
	"hrsh7th/cmp-nvim-lsp",
	"hrsh7th/cmp-nvim-lua",
	"zbirenbaum/copilot.lua",
	-- { 'akinsho/bufferline.nvim', tag = "v2.*", requires = 'kyazdani42/nvim-web-devicons' }
	-- "moll/vim-bbye"
	-- {
	--   'nvim-lualine/lualine.nvim',
	--   requires = { 'kyazdani42/nvim-web-devicons', opt = true }
	-- }
	"jose-elias-alvarez/typescript.nvim",
	"mlaursen/vim-react-snippets",

	-- snippets
	-- LSP
	"neovim/nvim-lspconfig", -- enable LSP
	"williamboman/nvim-lsp-installer", -- simple to language server installer
	"jose-elias-alvarez/null-ls.nvim", -- for formatters and linters
	-- {
	--   "folke/trouble.nvim",
	--   requires = "kyazdani42/nvim-web-devicons",
	--   config = function()
	--     require("trouble").setup {
	--       mode = "workspace_diagnostics"
	--       -- your configuration comes here
	--       -- or leave it empty to the default settings
	--       -- refer to the configuration section below
	--     }
	--   end
	-- }
	-- Telescope
	"nvim-telescope/telescope.nvim",
	"nvim-telescope/telescope-media-files.nvim",
	"LinArcX/telescope-env.nvim",
	"tpope/vim-fugitive",
	"BurntSushi/ripgrep",
	"smartpde/telescope-recent-files",
	-- {
	--   "neanias/telescope-lines.nvim",
	--   requires = "nvim-telescope/telescope.nvim",
	-- })
	-- {
	--   "aaronhallaert/advanced-git-search.nvim",
	--   config = function()
	--     require("telescope").load_extension("advanced_git_search")
	--   end,
	--   requires = {
	--     "nvim-telescope/telescope.nvim",
	--     -- to show diff splits and open commits in browser
	--     "tpope/vim-fugitive",
	--   },
	-- })
	--
	-- -- Treesitter
	-- { 'nvim-treesitter/nvim-treesitter', run = 'TSUpdate' }
	-- 'p00f/nvim-ts-rainbow'
	-- 'JoosepAlviste/nvim-ts-context-commentstring'
	-- {
	--   "SmiteshP/nvim-navic",
	--   requires = "neovim/nvim-lspconfig"
	-- }

	-- Git
	"lewis6991/gitsigns.nvim",

	-- Testing
	--[[ 'David-Kunz/jester' ]]
	-- PackageJSON
	-- {
	--   "vuki656/package-info.nvim",
	--   requires = "MunifTanjim/nui.nvim",
	-- })
	-- {
	--   'CosmicNvim/cosmic-ui',
	--   requires = { 'MunifTanjim/nui.nvim', 'nvim-lua/plenary.nvim' },
	--   config = function()
	--     require('cosmic-ui').setup()
	--   end,
	-- })

	-- {
	--   "lewis6991/hover.nvim",
	--   config = function()
	--     require("hover").setup {
	--       init = function()
	--         -- Require providers
	--         require("hover.providers.lsp")
	--         require('hover.providers.gh')
	--         -- require('hover.providers.jira')
	--         -- require('hover.providers.man')
	--         -- require('hover.providers.dictionary')
	--       end,
	--       preview_opts = {
	--         border = nil
	--       },
	--       -- Whether the contents of a currently open hoindow should be moved
	--       -- to a :h preview-window when pressing the hover keymap.
	--       preview_window = false,
	--       title = true
	--     }
	--
	--     -- Setup keymaps
	--     vim.keymap.set("n", "K", require("hover").hover, { desc = "hover.nvim" })
	--     vim.keymap.set("n", "gK", require("hover").hover_select, { desc = "hover.nvim (select)" })
	--   end
	-- }
	"antoinemadec/FixCursorHold.nvim",
	-- {
	--   'kosayoda/nvim-lightbulb',
	--   requires = 'antoinemadec/FixCursorHold.nvim',
	-- }
	"folke/neodev.nvim",
	"folke/flash.nvim",

	-- {
	--   "nvim-neotest/neotest",
	--   requires = {
	--     "nvim-lua/plenary.nvim",
	--     "nvim-treesitter/nvim-treesitter",
	--     'haydenmeade/neotest-jest',
	--     "antoinemadec/FixCursorHold.nvim",
	--     'mfussenegger/nvim-dap',
	--     'folke/neodev.nvim'
	--   }
	-- }
	"andersevenrud/nvim_context_vt",
	"lukas-reineke/indent-blankline.nvim",
}
