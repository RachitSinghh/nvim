return {
  "nvim-telescope/telescope.nvim",
  tag = "0.1.5",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    require("telescope").setup({
      defaults = {
        file_ignore_patterns = { "go/pkg/mod", "node_modules", "%.git/", "Library" },
      },
    })
    local builtin = require("telescope.builtin")
    vim.keymap.set("n", "<C-p>", function() builtin.find_files({ hidden = true }) end, {})
    vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
  end,
}
