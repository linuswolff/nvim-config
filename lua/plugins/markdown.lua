-- ~/.config/nvim/lua/plugins/markdown.lua
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-mini/mini.nvim", -- Note: nvim-mini/ not echasnovski/
    },
    opts = {}, -- THIS IS THE KEY! Enables defaults.
  },
  {
    "brianhuster/live-preview.nvim",
    ft = { "markdown", "html", "svg" },
    cmd = { "LivePreview" },
    keys = {
      { "<leader>mp", "<cmd>LivePreview start<cr>", desc = "Start Markdown Preview" },
      { "<leader>ms", "<cmd>LivePreview close<cr>", desc = "Stop Markdown Preview" },
    },
  },
}
