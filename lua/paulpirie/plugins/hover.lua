return {
	"lewis6991/hover.nvim",
	event = "BufEnter",
	config = function()
		local hover = require("hover")
		hover.setup({
			init = function()
				require("hover.providers.lsp")
				require("hover.providers.gh")
				require("hover.providers.gh_user")
				require("hover.providers.jira")
				require("hover.providers.dap")
				require("hover.providers.man")
				require("hover.providers.dictionary")
			end,
			preview_opts = {
				border = "single",
			},
			preview_window = false,
			title = true,
		})
	end,
}
