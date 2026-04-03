return {
  {
    "nvim-mini/mini.align",
    version = false,
    opts = {},
    keys = {
      {
        "<leader>a",
        function()
          vim.cmd("normal ga=")
        end,
        mode = "x",
        desc = "Align by =",
      },
    },
  },
}
