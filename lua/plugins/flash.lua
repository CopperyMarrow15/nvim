return {
  "folke/flash.nvim",
  keys = {
    -- Disable the default S mapping in visual mode
    { "S", mode = { "x" }, false },
    -- Keep Flash Treesitter on S only in normal and operator-pending modes
    {
      "S",
      mode = { "n", "o" },
      function()
        require("flash").treesitter()
      end,
      desc = "Flash Treesitter",
    },
  },
}
