return {
  {
    "supermaven-inc/supermaven-nvim",
    config = function()
      require("supermaven-nvim").setup({
        keymaps = {
          accept_suggestion = "<Tab>",
          accept_word = "<C-j>",
          clear_suggestion = "<C-]>",
        },
        ignore_filetypes = {}, -- Empty means works everywhere including markdown
        color = {
          suggestion_color = "#6e738d", -- Gray ghost text
        },
      })
    end,
  },
}
