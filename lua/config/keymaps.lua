-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

---@diagnostic disable: undefined-global

-- Disable LazyVim built-in terminal keymaps
vim.keymap.del("n", "<leader>ft")
vim.keymap.del("n", "<leader>fT")
vim.keymap.del("n", "<C-/>")

-- Track the directory of the current file
local last_dir = vim.loop.cwd()

vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    local bufname = vim.api.nvim_buf_get_name(0)

    if not bufname:match("term://") and bufname ~= "" then
      local dir = vim.fn.fnamemodify(bufname, ":p:h")

      if vim.fn.isdirectory(dir) == 1 then
        last_dir = dir
      end
    end
  end,
})

-- Setup terminal
local Terminal = require("toggleterm.terminal").Terminal

local term = Terminal:new({
  direction = "horizontal",
  close_on_exit = true,
})

-- Ctrl+\ toggles terminal in current file directory
vim.keymap.set("n", "<C-\\>", function()
  term.dir = last_dir
  term:toggle()
end, { desc = "Terminal (current file dir)" })

-- Escape exits terminal mode
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
