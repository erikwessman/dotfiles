local builtin = require('telescope.builtin')

-- Search (<leader>s) & ripgrep directory search
vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = "Search files" })
vim.keymap.set('n', '<leader>sp', builtin.live_grep, { desc = "Search project (ripgrep)" })
vim.keymap.set('n', '<leader>sa', builtin.builtin, { desc = "Search everywhere (all pickers)" })
vim.keymap.set('n', '<leader>sw', builtin.grep_string, { desc = "Search word under cursor (ripgrep)" })
vim.keymap.set('n', '<leader>ss', builtin.lsp_dynamic_workspace_symbols, { desc = "Search workspace symbols" })
vim.keymap.set('n', '<leader>sb', builtin.buffers, { desc = "Search open buffers" })
vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = "Search help tags" })
vim.keymap.set('n', '<C-p>', builtin.git_files, { desc = "Search git files" })
vim.keymap.set('n', '<C-f>', function()
  local search = vim.fn.input("Grep > ")
  if search ~= "" then
    builtin.grep_string({ search = search })
  end
end, { desc = "Grep project (ripgrep)" })

-- File navigation (<leader>f)
vim.keymap.set('n', '<leader>ff', builtin.oldfiles, { desc = "Recent files" })
vim.keymap.set('n', '<leader>fs', builtin.lsp_document_symbols, { desc = "File structure (document symbols)" })

-- Go to usages
vim.keymap.set('n', 'gu', builtin.lsp_references, { desc = "Show usages (references)" })

-- Git (<leader>g)
vim.keymap.set('n', '<leader>gb', builtin.git_branches, { desc = "Git branches" })
vim.keymap.set('n', '<leader>gl', builtin.git_commits, { desc = "Git log (commits)" })

-- Errors / Diagnostics (<leader>e)
vim.keymap.set('n', '<leader>el', builtin.diagnostics, { desc = "List all diagnostics" })

-- Configure and load telescope-ui-select extension
require('telescope').setup({
  extensions = {
    ["ui-select"] = {
      require("telescope.themes").get_dropdown {}
    }
  }
})
require("telescope").load_extension("ui-select")
