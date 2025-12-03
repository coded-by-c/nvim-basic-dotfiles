return {
  {
    -- File explorer minimalista
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- Iconos de archivos (opcional)
    cmd = "Oil", -- Se carga solo cuando ejecutas :Oil (lazy load)
    keys = {
      { "-", "<cmd>Oil<CR>", desc = "Abrir Oil en el directorio actual" },
    },
    opts = {
      -- ==========================================================
      -- CONFIGURACIÓN BÁSICA
      -- ==========================================================
      default_file_explorer = true, -- Reemplaza netrw
      view_options = {
        show_hidden = true, -- Mostrar archivos ocultos (opcional)
      },
      float = {
        padding = 4,
        max_width = 90,
        max_height = 0.8,
        border = "rounded",
        win_options = {
          winblend = 0,
        },
      },
      keymaps = {
        ["q"] = "actions.close",  -- Cerrar Oil
        ["<CR>"] = "actions.select", -- Abrir archivo/directorio
        ["-"] = "actions.parent", -- Subir un nivel
        ["_"] = "actions.open_cwd", -- Abrir cwd
        ["<C-s>"] = "actions.select_split", -- Abrir en split horizontal
        ["<C-v>"] = "actions.select_vsplit", -- Abrir en split vertical
        ["<C-t>"] = "actions.select_tab", -- Abrir en nueva pestaña
      },
    },
    config = function(_, opts)
      require("oil").setup(opts)
    end,
  },
}

