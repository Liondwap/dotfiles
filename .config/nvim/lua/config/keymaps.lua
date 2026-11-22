-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.api.nvim_create_user_command("Gt", function()
  vim.cmd("update")
  local file = vim.fn.expand("%")
  if file == "" then
    vim.notify("Буфер пуст (нет файла на диске)", vim.log.levels.WARN)
    return
  end

  local cmd = string.format('git add %s && git commit -m "solution added" && git push', vim.fn.shellescape(file))

  -- Открывает всплывающий терминал Snacks с выполнением команды
  Snacks.terminal.open(cmd, {
    interactive = true,
    auto_close = false, -- окно не закроется сразу, чтобы успеть прочитать результат/ошибку
  })
end, { desc = "Git add current file, commit and push" })
vim.keymap.set("n", "<leader>gt", "<cmd>Gt<cr>", { desc = "Git push current solution" })
