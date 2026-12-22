return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<C-P>", "<cmd>Telescope buffers<CR>", desc = "バッファ一覧" },
      { "<C-N>", function()
          require("telescope.builtin").find_files({ cwd = vim.fn.expand("%:p:h") })
        end, desc = "同ディレクトリのファイル一覧" },
      { "<C-Z>", "<cmd>Telescope oldfiles<CR>", desc = "最近使ったファイル" },
      { "<C-Y>", "<cmd>Telescope registers<CR>", desc = "レジスタ(yank履歴)" },
    },
    opts = {
      defaults = {
        sorting_strategy = "ascending",
        layout_config = {
          prompt_position = "top",
        },
      },
    },
  },
}
