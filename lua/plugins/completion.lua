return {
  {
    "saghen/blink.cmp",
    opts = {
      keymap = {
        preset = "enter", -- Use Enter to accept (Safer for markdown writing)
        -- OR use "super-tab" if you want Tab to accept everything:
        -- preset = "super-tab",

        -- Custom setup: Tab for snippets/completion, Enter to accept
        ["<Tab>"] = {
          function(cmp)
            if cmp.snippet_active() then
              return cmp.accept()
            else
              return cmp.select_and_accept()
            end
          end,
          "snippet_forward",
          "fallback",
        },
        ["<S-Tab>"] = { "snippet_backward", "fallback" },
      },

      completion = {
        -- Show completion menu automatically
        trigger = {
          prefetch_on_insert = true,
        },
        -- Documentation popup (helpful for markdown links/refs)
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 500,
        },
      },

      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
        -- For Markdown写作, add dictionary if you want:
        -- per_filetype = {
        --   markdown = { inherit_defaults = true, "dictionary" },
        -- },
      },
    },
  },
}
