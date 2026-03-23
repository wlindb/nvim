return {
  "nvim-neotest/neotest",
  dependencies = {
    { "nvim-lua/plenary.nvim" },
    { "nvim-neotest/neotest-plenary" },
    {
      "fredrikaverpil/neotest-golang",
      dependencies = { { "leoluz/nvim-dap-go", opts = {} } },
    },
  },
  opts = function(_, opts)
    opts.log_level = 4 -- enable full debug logging
    opts.adapters = vim.list_extend(opts.adapters or {}, {
      require "neotest-golang" {},
    })
    return opts
  end,
}
