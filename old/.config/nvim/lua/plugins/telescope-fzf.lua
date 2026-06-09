return {
  {
    "nvim-telescope/telescope-fzf-native.nvim",
    build = "make",
    -- make sure telescope is present *before* we call load_extension
    dependencies = { "nvim-telescope/telescope.nvim" },
    -- only load the extension if telescope is available
    config = function()
      local ok, telescope = pcall(require, "telescope")
      if ok then
        telescope.load_extension("fzf")
      end
    end,
    -- (optional) skip on systems without `make`
    cond = function()
      return vim.fn.executable("make") == 1
    end,
  },
}
