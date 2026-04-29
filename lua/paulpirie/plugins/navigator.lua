return {
	"ray-x/navigator.lua",

	enabled = false,
	dependencies = {
		"ray-x/guihua.lua",
		"neovim/nvim-lspconfig",
	},
	config = function()
		local navigator = require("navigator")
		navigator.setup({
			mason = true,
		})
	end,
}
