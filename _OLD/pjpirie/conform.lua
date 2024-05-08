require("conform").setup({
  formatters_by_ft = {
    javascript = { { "prettierd", "prettier" } },
    typecript = { { "prettierd", "prettier" } },
    javascriptreact = { { "prettierd", "prettier" } },
    typecriptreact = { { "prettierd", "prettier" } },
    svelte = { { "prettierd", "prettier" } },
    css = { { "prettierd", "prettier" } },
    html = { { "prettierd", "prettier" } },
    json = { { "prettierd", "prettier" } },
    yaml = { { "prettierd", "prettier" } },
    markdown = { { "prettierd", "prettier" } },
    graphql = { { "prettierd", "prettier" } },
    lua = { "stylua" },
    python = { "isort", "black" },
  },
})
