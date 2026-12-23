return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "saghen/blink.cmp",
  },
  config = function()
    require("mason-lspconfig").setup({
      ensure_installed = {
        "ts_ls",
        "tailwindcss",
      },
      automatic_installation = true,
    })

    vim.lsp.config("lua_ls", {
      cmd = { "/usr/sbin/lua-language-server" },
      filetypes = { "lua" },
      settings = {
        Lua = {
          runtime = { version = "LuaJIT" },
          diagnostics = { globals = { "vim" } },
          workspace = {
            checkThirdParty = false,
            library = vim.api.nvim_get_runtime_file("", true),
          },
          telemetry = { enable = false },
        },
      },
    })
    vim.lsp.enable("lua_ls")

    vim.lsp.config("ruff", {
      cmd = { "ruff", "server" },
      root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" }
    })
    vim.lsp.enable("ruff")

    for _, server in ipairs({ "ts_ls", "tailwindcss", "eslint" }) do
      vim.lsp.enable(server)
    end

    local signs = { Error = "󰅚", Warn = "󰀪", Hint = "󰌶", Info = "󰋼" }
    for severity, icon in pairs(signs) do
      local name = "DiagnosticSign" .. severity
      vim.fn.sign_define(name, { text = icon, texthl = name, numhl = "" })
    end

    vim.diagnostic.config({
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = signs.Error,
          [vim.diagnostic.severity.WARN] = signs.Warn,
          [vim.diagnostic.severity.HINT] = signs.Hint,
          [vim.diagnostic.severity.INFO] = signs.Info,
        }
      }
    })
  end,
}
