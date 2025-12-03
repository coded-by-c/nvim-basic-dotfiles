return {
  {
    -- Resalta y lista comentarios tipo TODO, FIXME, HACK, NOTE, etc.
    "folke/todo-comments.nvim",
    event = { "BufReadPost", "BufNewFile" }, -- Carga al abrir archivos
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      -- ==========================================================
      -- CONFIGURACIÓN BÁSICA
      -- ==========================================================
      signs = true, -- Muestra íconos en el signo de la izquierda
      sign_priority = 8,
      highlight = {
        keyword = "wide",  -- resalta palabra y fondo
        after = "fg",      -- color del texto después del keyword
      },
      keywords = {
        FIX = { icon = " ", color = "error", alt = { "FIXME", "BUG", "FIXIT", "ISSUE" } },
        TODO = { icon = " ", color = "info" },
        HACK = { icon = " ", color = "warning" },
        WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
        PERF = { icon = " ", color = "default", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
        NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
      },
      colors = {
        error = { "DiagnosticError", "ErrorMsg", "#DC2626" },
        warning = { "DiagnosticWarn", "WarningMsg", "#FBBF24" },
        info = { "DiagnosticInfo", "#2563EB" },
        hint = { "DiagnosticHint", "#10B981" },
        default = { "Identifier", "#7C3AED" },
      },
      -- Integración con Telescope (si está instalado)
      search = {
        command = "rg",
        args = { "--color=never", "--no-heading", "--with-filename", "--line-number", "--column" },
      },
    },
    keys = {
      -- ==========================================================
      -- ATAJOS ÚTILES
      -- ==========================================================
      { "]t", function() require("todo-comments").jump_next() end, desc = "Siguiente TODO" },
      { "[t", function() require("todo-comments").jump_prev() end, desc = "Anterior TODO" },
      { "<leader>tt", "<cmd>TodoTelescope<CR>", desc = "Buscar TODOs con Telescope" },
      { "<leader>tl", "<cmd>TodoLocList<CR>", desc = "Abrir TODOs en lista de ubicación" },
      { "<leader>tq", "<cmd>TodoQuickFix<CR>", desc = "Abrir TODOs en lista de quickfix" },
    },
    config = function(_, opts)
      require("todo-comments").setup(opts)
    end,
  },
}

