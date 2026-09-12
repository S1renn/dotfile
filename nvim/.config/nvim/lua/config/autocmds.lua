-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = "*.v",
  callback = function()
    vim.bo.filetype = "verilog"
  end,
})

vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost" }, {
  pattern = { "*.v", "*.sv", "*.svh" },
  callback = function()
    local root = vim.fs.root(0, { ".git", "Makefile" })
    if not root then
      return
    end

    vim.fn.system({
      "sh",
      "-c",
      string.format(
        [[cd %q && find . -type f \( -name "*.v" -o -name "*.sv" -o -name "*.svh" \) | sort > verible.filelist]],
        root
      ),
    })
  end,
})
