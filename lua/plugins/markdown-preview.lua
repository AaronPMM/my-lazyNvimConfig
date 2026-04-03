return {
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },
    build = function()
      vim.fn["mkdp#util#install"]()
    end,
    init = function()
      vim.g.mkdp_filetypes = { "markdown" }

      -- 预览页默认会自动关闭
      vim.g.mkdp_auto_close = 1

      -- 打开预览页后，编辑 markdown 时自动刷新
      vim.g.mkdp_refresh_slow = 0

      -- 保存或离开插入模式时刷新
      vim.g.mkdp_command_for_global = 0

      -- 仅预览 markdown 文件
      vim.g.mkdp_open_to_the_world = 0

      -- 本机地址
      vim.g.mkdp_open_ip = "127.0.0.1"

      -- 默认浏览器，留空表示使用系统默认浏览器
      vim.g.mkdp_browser = ""

      -- 预览页标题
      vim.g.mkdp_page_title = "${name}"

      -- echo 预览地址
      vim.g.mkdp_echo_preview_url = 1

      -- 使用默认主题
      vim.g.mkdp_theme = "dark"

      -- 不使用自定义 markdown css
      vim.g.mkdp_markdown_css = ""

      -- 不使用自定义高亮 css
      vim.g.mkdp_highlight_css = ""

      -- 端口留空，自动分配
      vim.g.mkdp_port = ""

      -- 浏览器打开方式：空表示默认
      vim.g.mkdp_browserfunc = ""

      -- 组合预览选项
      vim.g.mkdp_preview_options = {
        mkit = {},
        katex = {},
        uml = {},
        maid = {},
        disable_sync_scroll = 0,
        sync_scroll_type = "middle",
        hide_yaml_meta = 1,
        sequence_diagrams = {},
        flowchart_diagrams = {},
        content_editable = false,
        disable_filename = 0,
        toc = {},
      }
    end,
    keys = {
      { "<leader>mp", "<cmd>MarkdownPreviewToggle<cr>", desc = "Markdown Preview" },
      { "<leader>mo", "<cmd>MarkdownPreview<cr>", desc = "Markdown Preview Open" },
      { "<leader>ms", "<cmd>MarkdownPreviewStop<cr>", desc = "Markdown Preview Stop" },
    },
  },
  {
    "folke/which-key.nvim",
    opts = function(_, opts)
      local wk = require("which-key")
      wk.add({
        { "<leader>m", group = "markdown", icon = "" },
      })
    end,
  },
}
