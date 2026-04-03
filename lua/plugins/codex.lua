return {
  {
    "dimfeld/codex.nvim",
    dependencies = {
      "folke/snacks.nvim",
    },
    cmd = { "Codex", "CodexHere" },
    opts = {},
    keys = {
      { "<leader>cC", "<cmd>Codex<cr>", desc = "Codex Open" },
      { "<leader>cc", "<cmd>CodexHere<cr>", desc = "Codex Current File" },
      { "<leader>cc", ":'<,'>CodexHere<cr>", mode = "v", desc = "Codex Selection" },
    },
  },
}
