return {
  {
    -- Plugin base para configurar servidores LSP
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" }, -- Carga cuando abres o creas un archivo (eficiente)
    dependencies = {
      "williamboman/mason.nvim",           -- Gestor de binarios LSP/DAP/Linters
      "williamboman/mason-lspconfig.nvim", -- Conector entre mason y lspconfig
      "hrsh7th/cmp-nvim-lsp",              -- Mejora integración con autocompletado
    },
    config = function()
      -- ==========================================================
      -- CONFIGURACIÓN BÁSICA DEL ECOSISTEMA LSP
      -- ==========================================================

      -- Inicializar mason (instalador de servidores)
      require("mason").setup()

      -- mason-lspconfig conecta mason con nvim-lspconfig
      require("mason-lspconfig").setup({
        ensure_installed = {
          "lua_ls",    -- Servidor para Lua
          "bashls",    -- Servidor para Bash
          "pyright",   -- Servidor para Python
          "ts_ls",     -- Servidor para TypeScript/JavaScript
        },
        automatic_installation = true,
      })

      -- Capabilities para integrarse con nvim-cmp
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- ==========================================================
      -- FUNCIÓN COMÚN PARA CUANDO UN SERVIDOR SE CONECTA
      -- ==========================================================
      local on_attach = function(_, bufnr)
        local map = function(mode, keys, func, desc)
          vim.keymap.set(mode, keys, func, { buffer = bufnr, desc = "LSP: " .. desc })
        end

        -- Atajos útiles para trabajar con LSP
        map("n", "gd", vim.lsp.buf.definition, "Ir a definición")
        map("n", "gr", vim.lsp.buf.references, "Ver referencias")
        map("n", "gi", vim.lsp.buf.implementation, "Ver implementaciones")
        map("n", "K", vim.lsp.buf.hover, "Mostrar documentación")
        map("n", "<leader>rn", vim.lsp.buf.rename, "Renombrar símbolo")
        map("n", "<leader>ca", vim.lsp.buf.code_action, "Acción de código")
        map("n", "[d", vim.diagnostic.goto_prev, "Diagnóstico anterior")
        map("n", "]d", vim.diagnostic.goto_next, "Siguiente diagnóstico")
        map("n", "<leader>e", vim.diagnostic.open_float, "Mostrar error flotante")
        map("n", "<leader>q", vim.diagnostic.setloclist, "Enviar diagnósticos a lista")
      end

      -- ==========================================================
      -- CONFIGURAR SERVIDORES LSP
      -- ==========================================================
      local lspconfig = require("lspconfig")

      -- Lista de servidores básicos
      local servers = { "lua_ls", "bashls", "pyright", "ts_ls" }

      for _, server in ipairs(servers) do
        lspconfig[server].setup({
          on_attach = on_attach,
          capabilities = capabilities,
        })
      end

      -- Configuración especial para el servidor de Lua (neovim config awareness)
      lspconfig.lua_ls.setup({
        on_attach = on_attach,
        capabilities = capabilities,
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
            workspace = { checkThirdParty = false },
          },
        },
      })
    end,
  },
}

