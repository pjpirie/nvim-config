return {
	"hrsh7th/nvim-cmp", -- The completion plugin
	event = "InsertEnter",
	dependencies = {
		"hrsh7th/cmp-buffer", -- buffer completions
		"hrsh7th/cmp-path", -- path completions
		"hrsh7th/cmp-cmdline", -- cmdline completions
		"onsails/lspkind.nvim",
		"L3MON4D3/LuaSnip",
		"saadparwaiz1/cmp_luasnip", -- snippet completions
		"rafamadriz/friendly-snippets", -- a bunch of snippets to
	},
	config = function()
		local cmp = require("cmp")
		local luasnip = require("luasnip")
		local lspkind = require("lspkind")

		require("luasnip/loaders/from_vscode").lazy_load()
		require("luasnip/loaders/from_vscode").lazy_load({ paths = { "./snippets" } })

		cmp.setup({
			snippet = {
				expand = function(args)
					luasnip.lsp_expand(args.body)
				end,
			},
			mapping = {
				["<C-k>"] = cmp.mapping.select_prev_item(),
				["<C-j>"] = cmp.mapping.select_next_item(),
				["<C-b>"] = cmp.mapping(cmp.mapping.scroll_docs(-1), { "i", "c" }),
				["<C-f>"] = cmp.mapping(cmp.mapping.scroll_docs(1), { "i", "c" }),
				["<C-Space>"] = cmp.mapping(cmp.mapping.complete(), { "i", "c" }),
				["<C-y>"] = cmp.config.disable,
				["<C-e>"] = cmp.mapping({
					i = cmp.mapping.abort(),
					c = cmp.mapping.close(),
				}),
				["<CR>"] = cmp.mapping.confirm({ select = true }),
				-- ["<Tab>"] = cmp.mapping(function(fallback)
				--   if cmp.visible() then
				--     cmp.select_next_item()
				--   elseif luasnip.expandable() then
				--     luasnip.expand()
				--   elseif luasnip.expand_or_jumpable() then
				--     luasnip.expand_or_jump()
				--   elseif check_backspace() then
				--     fallback()
				--   else
				--     fallback()
				--   end
				-- end, {
				--   "i",
				--   "s",
				-- }),
				-- ["<S-Tab>"] = cmp.mapping(function(fallback)
				-- 	if cmp.visible() then
				-- 		cmp.select_prev_item()
				-- 	elseif luasnip.jumpable(-1) then
				-- 		luasnip.jump(-1)
				-- 	else
				-- 		fallback()
				-- 	end
				-- end, {
				-- 	"i",
				-- 	"s",
				-- }),
			},
			--[[ window = { ]]
			--[[   documentation = cmp.config.window.bordered(), ]]
			--[[   completion = cmp.config.window.bordered() ]]
			--[[ }, ]]
			--[[ formatting = { ]]
			--[[   fields = { "kind", "abbr", "menu" }, ]]
			--[[   format = function(entry, vim_item) ]]
			--[[     -- Kind icons ]]
			--[[     vim_item.kind = string.format("%s", kind_icons[vim_item.kind]) ]]
			--[[     -- vim_item.kind = string.format('%s %s', kind_icons[vim_item.kind], vim_item.kind) -- This concatonates the icons with the name of the item kind ]]
			--[[     vim_item.menu = ({ ]]
			--[[       nvim_lsp = "[LSP]", ]]
			--[[       buffer = "[Buffer]", ]]
			--[[       path = "[Path]", ]]
			--[[       nvim_lua = "[~LUA]", ]]
			--[[       luasnip = "[L-Snip]", ]]
			--[[     })[entry.source.name] ]]
			--[[     return vim_item ]]
			--[[   end, ]]
			--[[ }, ]]
			window = {
				completion = {
					winhighlight = "Normal:Pmenu,FloatBorder:Pmenu,Search:None",
					col_offset = -3,
					side_padding = 0,
				},
				documentation = cmp.config.window.bordered(),
			},
			formatting = {
				fields = { "kind", "abbr", "menu" },
				format = function(entry, vim_item)
					local kind = require("lspkind").cmp_format({ mode = "symbol_text", maxwidth = 50 })(entry, vim_item)
					local strings = vim.split(kind.kind, "%s", { trimempty = true })
					kind.kind = " " .. strings[1] .. " "
					kind.menu = "    (" .. strings[2] .. ")"

					return kind
				end,
			},
			sources = {
				{ name = "nvim_lsp" },
				{ name = "luasnip" },
				{ name = "buffer" },
				{ name = "path" },
				{ name = "nvim_lua" },
			},
			confirm_opts = {
				behavior = cmp.ConfirmBehavior.Replace,
				select = false,
			},
			experimental = {
				ghost_text = false,
			},
		})
	end,
}
