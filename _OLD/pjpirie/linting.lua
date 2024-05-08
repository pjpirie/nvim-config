require('lint').linters_by_ft = {
  javascript = { "eslisnt_d", "eslisnt" },
  typecript = { "eslisnt_d", "eslisnt" },
  javascriptreact = { "eslisnt_d", "eslisnt" },
  typecriptreact = { "eslisnt_d", "eslisnt" },
  svelte = { "eslisnt_d", "eslisnt" },
  css = { "eslisnt_d", "eslisnt" },
  html = { "eslisnt_d", "eslisnt" },
  json = { "jsonlint", "eslisnt_d", "eslisnt" },
  yaml = { "yamllint", "eslisnt_d", "eslisnt" },
  markdown = { "eslisnt_d", "eslisnt" },
  graphql = { "eslisnt_d", "eslisnt" },
  lua = { "luacheck" },
  python = { "pylint" },
  php = { "php" }
}

vim.api.nvim_create_autocmd({ "BufWritePost" }, {
  callback = function()
    require("lint").try_lint()
  end,
})
