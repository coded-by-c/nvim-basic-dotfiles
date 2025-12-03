local lsp_formatting_group = vim.api.nvim_create_augroup("LspFormatting", {})

return {
  {
    -- Plugin principal (antes null-ls)
    "nvimtools/none-ls.nvim",
    event = { "BufReadPre", "BufNewFile" }, -- Carga solo cuando abras un archivo
    dependencies = {
      "williamboman/mason.nvim",            -- Instala herramientas externas fácilmente
      "jay-babu/mason-null-ls.nvim",        -- Conecta mason con none-ls
    },
    config = function()
      -- ==========================================================
      -- CONFIGURACIÓN BÁSICA DE none-ls
      -- ==========================================================

      local null_ls = require("null-ls")

      -- Fuentes comunes (formatters, linters, code actions)
      local formatting = null_ls.builtins.formatting
      local diagnostics = null_ls.builtins.diagnostics
      local code_actions = null_ls.builtins.code_actions

      -- ==========================================================
      -- CONFIGURAR none-ls
      -- ==========================================================
      null_ls.setup({
        sources = {
          -- FORMATTERS
          formatting.prettier,      -- JS, TS, JSON, CSS, HTML, Markdown
          formatting.stylua,        -- Lua
          formatting.black,         -- Python
          formatting.shfmt,         -- Shell scripts

          -- LINTERS / DIAGNÓSTICOS
          diagnostics.eslint,     -- JS / TS / React
          diagnostics.shellcheck,   -- Bash / Sh

          -- ACCIONES DE CÓDIGO
          code_actions.eslint,
        },

        -- Opcional: formatear al guardar
        on_attach = function(client, bufnr)
          if client.supports_method("textDocument/formatting") then
            vim.api.nvim_clear_autocmds({ group = "LspFormatting", buffer = bufnr })
            vim.api.nvim_create_autocmd("BufWritePre", {
              group = vim.api.nvim_create_augroup("LspFormatting", {}),
              buffer = bufnr,
              callback = function()
                vim.lsp.buf.format({ bufnr = bufnr })
              end,
            })
          end
        end,
      })

      -- ==========================================================
      -- CONFIGURAR mason-null-ls (instalación automática)
      -- ==========================================================
      require("mason-null-ls").setup({
        ensure_installed = {
          "prettier",
          "stylua",
          "black",
          "shfmt",
          "eslint",
          "shellcheck",
        },
        automatic_installation = true,
      })
    end,
  },
}

