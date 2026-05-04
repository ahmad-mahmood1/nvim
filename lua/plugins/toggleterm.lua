return {
  "akinsho/toggleterm.nvim",
  version = "*",
  keys = {
    { "<C-\\>", "<cmd>ToggleTerm<cr>", desc = "Toggle horizontal terminal" },
    { "<leader>tf", "<cmd>ToggleTerm direction=float<cr>", desc = "Float terminal" },
    { "<leader>th", "<cmd>ToggleTerm direction=horizontal size=15<cr>", desc = "Horizontal terminal" },
    { "<leader>tv", "<cmd>ToggleTerm direction=vertical size=60<cr>", desc = "Vertical terminal" },
    { "<leader>ta", "<cmd>ToggleTermToggleAll<cr>", desc = "Toggle all terminals" },
    { "<leader>t1", "<cmd>1ToggleTerm<cr>", desc = "Terminal 1" },
    { "<leader>t2", "<cmd>2ToggleTerm<cr>", desc = "Terminal 2" },
    { "<leader>t3", "<cmd>3ToggleTerm<cr>", desc = "Terminal 3" },
    { "<leader>ts", "<cmd>ToggleTermSendCurrentLine<cr>", desc = "Send line to terminal" },
    { "<leader>ts", "<cmd>ToggleTermSendVisualLines<cr>", mode = "v", desc = "Send selection to terminal" },
  },
  opts = {
    size = function(term)
      if term.direction == "horizontal" then
        return 15
      elseif term.direction == "vertical" then
        return vim.o.columns * 0.4
      end
    end,
    open_mapping = [[<c-\>]],
    shade_terminals = true,
    start_in_insert = true,
    persist_size = true,
    direction = "horizontal",
    float_opts = {
      border = "curved",
      winblend = 0,
    },
  },
  config = function(_, opts)
    require("toggleterm").setup(opts)

    -- Navigate away from terminal without needing <C-\><C-n> first
    vim.keymap.set("t", "<C-h>", "<cmd>wincmd h<cr>", { desc = "Go to left window" })
    vim.keymap.set("t", "<C-j>", "<cmd>wincmd j<cr>", { desc = "Go to lower window" })
    vim.keymap.set("t", "<C-k>", "<cmd>wincmd k<cr>", { desc = "Go to upper window" })
    vim.keymap.set("t", "<C-l>", "<cmd>wincmd l<cr>", { desc = "Go to right window" })
    vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
  end,
}