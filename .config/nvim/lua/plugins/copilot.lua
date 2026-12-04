-- configuration for copilot plugin

return {
  "zbirenbaum/copilot.lua",
  cmd = "Copilot",
  event = "InsertEnter",
  config = function()
    require("copilot").setup {

      -- Suggestion configuration
      suggestion = {
        enabled = true,
        auto_trigger = true,
        debounce = 75,
        keymap = {
          accept_word = false,
          accept_line = false,
          accept = "<M-l>",
          next = "<M-]>",
          prev = "<M-[>",
          dismiss = "<C-]>",
        },

        -- Panel configuration
        panel = {
          enabled = false,
        },

        -- Filetype conf
        filetypes = {
          php = true,
          javascript = true,
          markdown = true,
          ["*"] = false,
        },
      },
    }
  end,
}
