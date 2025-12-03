return {
  {
    -- Plugin principal de autocompletado
    "hrsh7th/nvim-cmp",
    event = "InsertEnter", -- Carga solo cuando entres en modo inserción (optimiza rendimiento)
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",     -- Soporte para autocompletado con LSP
      "hrsh7th/cmp-buffer",       -- Autocompletado desde el buffer actual
      "hrsh7th/cmp-path",         -- Autocompletado de rutas del sistema
      "hrsh7th/cmp-cmdline",      -- Autocompletado en línea de comandos
      "L3MON4D3/LuaSnip",         -- Motor de snippets
      "saadparwaiz1/cmp_luasnip", -- Integración de cmp con luasnip
      "rafamadriz/friendly-snippets" -- Snippets predefinidos
    },
    config = function()
      -- Configuración básica de nvim-cmp
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      -- Cargar snippets por defecto
      require("luasnip.loaders.from_vscode").lazy_load()

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body) -- Expande los snippets de LuaSnip
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-b>"] = cmp.mapping.scroll_docs(-4), -- Desplazar hacia arriba en la documentación
          ["<C-f>"] = cmp.mapping.scroll_docs(4),  -- Desplazar hacia abajo
          ["<C-Space>"] = cmp.mapping.complete(),  -- Forzar menú de completado
          ["<C-e>"] = cmp.mapping.abort(),         -- Cancelar autocompletado
          ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Confirmar selección con Enter
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" }, -- sugerencias del servidor LSP
          { name = "luasnip" },  -- snippets
          { name = "buffer" },   -- texto del buffer
          { name = "path" },     -- rutas del sistema
        }),
        formatting = {
          format = function(entry, vim_item)
            -- Añadir íconos simples al tipo de fuente
            local menu_icon = {
              nvim_lsp = "[LSP]",
              luasnip = "[Snip]",
              buffer = "[Buf]",
              path = "[Path]",
            }
            vim_item.menu = menu_icon[entry.source.name]
            return vim_item
          end,
        },
      })
    end,
  },
}

