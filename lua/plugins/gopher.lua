return {
  "olexsmir/gopher.nvim",
  ft = "go",
  build = function()
    -- if not require("lazy.core.config").spec.plugins["mason.nvim"] then
    --   vim.print "Installing go dependencies..."
    --   vim.cmd.GoInstallDeps()
    -- end
  end,
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    { "williamboman/mason.nvim", optional = true },
    -- {
    --   "nvim-neotest/neotest",
    --   optional = true,
    --   dependencies = { "fredrikaverpil/neotest-golang" },
    --   opts = function(_, opts)
    --     if not opts.adapters then opts.adapters = {} end
    --     table.insert(opts.adapters, require "neotest-golang"(require("astrocore").plugin_opts "neotest-golang"))
    --   end,
    -- },
    {
      "AstroNvim/astrolsp",
      optional = true,
      ---@type AstroLSPOpts
      opts = {
        mappings = {
          n = {
            ["<leader>lgt"] = {
              "<cmd>GoTagAdd json<cr>",
              desc = "Go Tag Add json",
              cond = function(client, _) return client.name == "gopls" end,
            },
            ["<leader>lgT"] = {
              "<cmd>GoTagRm<cr>",
              desc = "Go Tag Remove",
              cond = function(client, _) return client.name == "gopls" end,
            },
            ["<leader>lge"] = {
              "<cmd>GoIfErr<cr>",
              desc = "Go If err",
              cond = function(client, _) return client.name == "gopls" end,
            },
          },
        },
      },
    },
  },
  opts = {},
}
