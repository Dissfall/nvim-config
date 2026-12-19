return {
  "mrcjkb/haskell-tools.nvim",
  version = "^4",
  ft = { "haskell", "lhaskell", "cabal", "cabalproject" },
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local ht = require("haskell-tools")
    local opts = {
      tools = {
        hls = {
          on_attached = function(_, bufnr)
            local map = vim.keymap.set
            map("n", "<leader>ha", ht.hoogle.hoogle_signature, { buffer = bufnr, desc = "Hoogle signature" })
            map("n", "<leader>he", ht.repl.toggle, { buffer = bufnr, desc = "Toggle GHCi REPL" })
            map("n", "<leader>hE", function()
              ht.repl.toggle(vim.api.nvim_buf_get_name(0))
            end, { buffer = bufnr, desc = "REPL for buffer" })
          end,
        },
      },
    }
    ht.setup(opts)
  end,
}
