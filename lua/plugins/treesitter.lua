return {
  'nvim-treesitter/nvim-treesitter',
  build = ":TSUpdate", -- Actualiza automáticamente los parsers
  event = { "BufReadPost", "BufNewFile" }, -- Lazy load al abrir archivos
  opts = {
    -- ==========================================================
    -- CONFIGURACIÓN BÁSICA DE TREESITTER
    -- ==========================================================
    ensure_installed = {
      'lua',
      'html',
      'css',
      'javascript',
      'typescript',
      'json',
      'vim',
      'tsx',
      'python',
      'gitignore',
      'markdown',
      'bash',
      'nix',
    },
    auto_install = true,
    highlight = {
      enable = true, -- Resaltado de sintaxis
      additional_vim_regex_highlighting = false,
    },
    indent = {
      enable = true -- Indentación basada en sintaxis
    },
  },
}
