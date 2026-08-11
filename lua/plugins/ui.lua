return {
  {
    "lukas-reineke/virt-column.nvim",
    event = "LazyFile",
    opts = {
      char = "┃", -- The character to use for the line (e.g., │, ┃, |, ┆)
      virtcolumn = "80", -- Display the line at character 80
    },
    config = function(_, opts)
      require("virt-column").setup(opts)
      -- Optional: Clear the native colorcolumn so they don't overlap
      vim.opt.colorcolumn = ""

      vim.api.nvim_set_hl(0, "VirtColumn", { fg = "#a89984", default = true })
    end,
  },
}
