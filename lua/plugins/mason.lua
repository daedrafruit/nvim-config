vim.pack.add { "https://github.com/williamboman/mason.nvim" }
require("mason").setup({
  ui = {
    icons = {
      package_installed = "✓",
      package_pending = "➜",
      package_uninstalled = "✗"
    }
  }
})

local mason_registry = require("mason-registry")

local ensure_installed = {
  "tree-sitter-cli", --treesitter

  "clangd", --cpp lsp
  "cpptools", --cpp debugger		

  "pyright", --python lsp
  "debugpy", --python debugger

  "lua-language-server", --lua lsp

  "jdtls", --java lsp

  "html-lsp", --html lsp
  "css-lsp", --css lsp
  "typescript-language-server", --react js etc
  "js-debug-adapter", -- react js debugger
}

mason_registry.refresh(function()
  for _, tool in ipairs(ensure_installed) do
    local package = mason_registry.get_package(tool)
    if not package:is_installed() then
      package:install()
    end
  end
end)

