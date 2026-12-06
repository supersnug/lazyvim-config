return {
  {
    "folke/noice.nvim",
    opts = function(_, opts)
      opts.cmdline = opts.cmdline or {}
      opts.cmdline.format = opts.cmdline.format or {}
      opts.cmdline.format.filter = opts.cmdline.format.filter or {}
      opts.cmdline.format.filter.title = " Shell "
    end,
  },
}
