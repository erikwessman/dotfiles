-- Global diagnostic / error navigation (<leader>e)
vim.keymap.set("n", "<leader>en", function()
  vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Go to next error" })
vim.keymap.set("n", "<leader>ep", function()
  vim.diagnostic.jump({ count = -1, float = true })
end, { desc = "Go to previous error" })
vim.keymap.set("n", "<leader>ed", function()
  vim.diagnostic.open_float()
end, { desc = "Show error diagnostic float" })

vim.api.nvim_create_autocmd('LspAttach', {
  desc = 'LSP actions',
  callback = function(event)
    local function opts(desc)
      return { buffer = event.buf, remap = false, desc = desc }
    end

    -- Go to Code
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts("Go to definition"))
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts("Go to declaration"))
    vim.keymap.set("n", "gy", vim.lsp.buf.type_definition, opts("Go to type definition"))
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts("Go to implementation"))
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts("Show hover info"))

    -- Actions (<leader>a & <leader>.)
    vim.keymap.set("n", "<leader>ah", vim.lsp.buf.hover, opts("Show hover info"))
    vim.keymap.set({ "n", "v" }, "<leader>am", vim.lsp.buf.code_action, opts("Show intentions / code actions"))
    vim.keymap.set({ "n", "v" }, "<leader>.", vim.lsp.buf.code_action, opts("Quick fix / intention"))
    vim.keymap.set("n", "<leader>af", vim.lsp.buf.format, opts("Format buffer"))

    -- Refactoring (<leader>r)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts("Rename element"))
    vim.keymap.set({ "n", "v" }, "<leader>rm", function()
      vim.lsp.buf.code_action({ context = { only = { "refactor.extract" } } })
    end, opts("Extract method / function"))
    vim.keymap.set({ "n", "v" }, "<leader>rv", function()
      vim.lsp.buf.code_action({ context = { only = { "refactor.extract" } } })
    end, opts("Introduce variable"))
    vim.keymap.set({ "n", "v" }, "<leader>rf", function()
      vim.lsp.buf.code_action({ context = { only = { "refactor" } } })
    end, opts("Introduce field / refactor"))
    vim.keymap.set("n", "<leader>rs", vim.lsp.buf.signature_help, opts("Signature help"))
    vim.keymap.set({ "n", "v" }, "<leader>rr", vim.lsp.buf.code_action, opts("Refactoring quicklist popup"))
  end,
})

local lsp_capabilities = require('cmp_nvim_lsp').default_capabilities()

require('mason').setup({})
require('mason-lspconfig').setup({
  ensure_installed = {
    "omnisharp", "pylsp", "yamlls", "bashls", "cssls", "html",
    "jsonls", "ts_ls", "lua_ls", "rust_analyzer", "jdtls",
    "dockerls", "marksman"
  },
  automatic_installation = true,
  handlers = {
    function(server_name)
      require('lspconfig')[server_name].setup({
        capabilities = lsp_capabilities,
      })
    end,
    lua_ls = function()
      require('lspconfig').lua_ls.setup({
        capabilities = lsp_capabilities,
        settings = {
          Lua = {
            diagnostics = {
              globals = { 'vim' }
            }
          }
        }
      })
    end,
  }
})

local cmp = require('cmp')
local cmp_select = {behavior = cmp.SelectBehavior.Select}

cmp.setup({
  sources = {
    {name = 'path'},
    {name = 'nvim_lsp'},
    {name = 'nvim_lua'},
  },
  mapping = cmp.mapping.preset.insert({
    ['<Up>'] = cmp.mapping.select_prev_item(cmp_select),
    ['<Down>'] = cmp.mapping.select_next_item(cmp_select),
    ['Y'] = cmp.mapping.confirm({ select = true }),
    ['<C-Space>'] = cmp.mapping.complete(),
  }),
})

-- Integrate nvim-autopairs with nvim-cmp (automatically add parentheses on confirmation)
local cmp_autopairs = require('nvim-autopairs.completion.cmp')
cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done())
