return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      local opts = {
        transparent = true,
        style = "night",
      }
      require("tokyonight").setup(opts)
      vim.cmd.colorscheme("tokyonight")
    end,
  },
  -- {
  --   "sainnhe/sonokai",
  --   lazy = false,
  --   priority = 1000,
  --   config = function()
  --     vim.g.sonokai_enable_italic = true
  --     vim.g.sonokai_style = "atlantis"
  --     vim.g.sonokai_transparent_background = 1
  --     vim.cmd.colorscheme("sonokai")
  --   end,
  -- },
}
