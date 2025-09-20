return {
  "sainnhe/gruvbox-material", -- Use the original plugin instead of fork
  lazy = false, -- Load immediately
  priority = 1000, -- Load before other plugins
  config = function()
    -- Set options BEFORE loading the colorscheme
    vim.g.gruvbox_material_background = "soft"
    vim.g.gruvbox_material_transparent_background = 1
    vim.opt.termguicolors = true
    vim.opt.background = "dark" -- or 'light'
    vim.cmd.colorscheme("gruvbox-material")
  end,
}
