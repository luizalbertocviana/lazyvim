-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("i", "jk", "<Esc>")
vim.keymap.set("n", "<leader>fs", "<cmd>w<cr>", { desc = "Save File" })

local function has_running_terminals()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].buftype == "terminal" then
      local job_id = vim.b[buf].terminal_job_id
      if job_id and vim.fn.jobwait({ job_id }, 0)[1] == -1 then
        return true
      end
    end
  end
  return false
end

vim.keymap.set("n", "<leader>qq", function()
  if has_running_terminals() then
    local choice = vim.fn.confirm("There are running terminal jobs. Quit anyway?", "&Yes\n&No", 2)
    if choice ~= 1 then
      return
    end
  end

  vim.cmd("qa")
end, { desc = "Quit (with terminal check)" })
