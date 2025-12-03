return {
  {
    -- Plugin de barra de estado
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy", -- Carga después de iniciar (no bloquea el arranque)
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- Iconos bonitos (opcional)
    config = function()
      -- ==========================================================
      -- CONFIGURACIÓN BÁSICA DE LUALINE
      -- ==========================================================
      local lualine = require("lualine")

      lualine.setup({
        options = {
          theme = "auto",           -- Detecta tema automáticamente
          globalstatus = true,      -- Una barra de estado global (Neovim 0.9+)
          icons_enabled = true,     -- Habilitar iconos si tienes nerd fonts
          section_separators = "",  -- Sin separadores elaborados (limpio)
          component_separators = "|",
        },
        sections = {
          -- Parte izquierda (modo, branch, etc.)
          lualine_a = { { "mode", icon = "" } },
          lualine_b = { "branch", "diff", "diagnostics" },

          -- Centro
          lualine_c = {
            {
              "filename",
              path = 1, -- 0 = nombre, 1 = ruta relativa, 2 = ruta completa
              symbols = { modified = "", readonly = "" },
            },
          },

          -- Parte derecha (filetype, progreso, posición)
          lualine_x = { "encoding", "fileformat", "filetype" },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
        inactive_sections = {
          -- Qué mostrar cuando una ventana no está activa
          lualine_a = {},
          lualine_b = {},
          lualine_c = { "filename" },
          lualine_x = { "location" },
          lualine_y = {},
          lualine_z = {},
        },
        extensions = { "nvim-tree", "lazy" }, -- Integra con otros plugins
      })
    end,
  },
}

