vim.pack.add { "https://github.com/neovim/nvim-lspconfig" }

vim.lsp.config('lua_ls', {
  settings = {
    Lua = { diagnostics = { globals = { "vim" } } },
  },
})

--java is handled by jdtls/ftplugin
vim.lsp.enable({
  'lua_ls',
  'pyright',
  'clangd',
  'html',
  'cssls',
  'gdscript',
  'ts_ls'
})

