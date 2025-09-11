return {
  -- Gruvbox colors
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000,
    opts = { contrast = "soft", transparent_mode = false },
    config = function(_, opts)
      require("gruvbox").setup(opts)
      vim.cmd.colorscheme("gruvbox")
    end,
  },

  -- Kitty-like cursor trail
  { "sphamba/smear-cursor.nvim", event = "VeryLazy", opts = {} },
}
